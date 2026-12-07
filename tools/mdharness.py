#!/usr/bin/env python3
"""mdharness.py - run a Genesis ROM headless, for testing the port.

    mdharness.py ROM FRAMES [--shot FRAME:FILE.png ...] [--ram FRAME:FILE.bin ...]
                 [--input SCRIPT] [--core atgames|PATH] [--wav FILE [--wav-from FRAME]]

Loads the ROM into the Genesis Plus GX libretro core (the distribution's
libretro-genesisplusgx package) through a minimal libretro front end, runs it
for FRAMES frames, and saves screenshots (PNG) and dumps of the 68000's 64 KB
of work RAM at the frames asked for. The input script has lines of
`FRAME BUTTONS` (as nesemu.py's: A B C Start Up Down Left Right, or `-`).
--wav saves the sound the core made (16-bit stereo, at the core's rate) as
a WAV file, from frame --wav-from on (default 0).

Also importable: MD(rom).run_frame(buttons), .frame (RGB rows), .ram(),
and with MD(rom, audio=True), .audio (the samples so far, as bytes) and
.save_wav(path).
"""

import ctypes as C
import os
import struct
import sys
import zlib

CORE = '/usr/lib/x86_64-linux-gnu/libretro/genesis_plus_gx_libretro.so'
# built by tools/gpgx_atgames.py: the same core acting like an AtGames handheld
ATGAMES_CORE = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
                            'build', 'cores', 'atgames.so')

RETRO_ENVIRONMENT_GET_CAN_DUPE = 3
RETRO_ENVIRONMENT_SET_PIXEL_FORMAT = 10
RETRO_ENVIRONMENT_GET_SYSTEM_DIRECTORY = 9
RETRO_ENVIRONMENT_GET_SAVE_DIRECTORY = 31
RETRO_ENVIRONMENT_GET_VARIABLE = 15
RETRO_ENVIRONMENT_GET_VARIABLE_UPDATE = 17
RETRO_MEMORY_SYSTEM_RAM = 2
PIXEL_XRGB8888 = 1

# libretro joypad ids
JOY = {'B': 0, 'Y': 1, 'Select': 2, 'Start': 3, 'Up': 4, 'Down': 5, 'Left': 6,
       'Right': 7, 'A': 8, 'X': 9, 'L': 10, 'R': 11, 'C': 8}
# Genesis Plus GX maps the pad: B -> A button, A -> B, Y -> C (default layout)
MD_TO_RETRO = {'A': 'Y', 'B': 'B', 'C': 'A', 'Start': 'Start', 'Up': 'Up', 'Down': 'Down',
               'Left': 'Left', 'Right': 'Right'}


class GameInfo(C.Structure):
    _fields_ = [('path', C.c_char_p), ('data', C.c_void_p), ('size', C.c_size_t),
                ('meta', C.c_char_p)]


ENV = C.CFUNCTYPE(C.c_bool, C.c_uint, C.c_void_p)
VIDEO = C.CFUNCTYPE(None, C.c_void_p, C.c_uint, C.c_uint, C.c_size_t)
AUDIO = C.CFUNCTYPE(None, C.c_int16, C.c_int16)
AUDIO_BATCH = C.CFUNCTYPE(C.c_size_t, C.c_void_p, C.c_size_t)
POLL = C.CFUNCTYPE(None)
STATE = C.CFUNCTYPE(C.c_int16, C.c_uint, C.c_uint, C.c_uint, C.c_uint)


class Timing(C.Structure):
    _fields_ = [('fps', C.c_double), ('sample_rate', C.c_double)]


class AVInfo(C.Structure):
    _fields_ = [('base_width', C.c_uint), ('base_height', C.c_uint), ('max_width', C.c_uint),
                ('max_height', C.c_uint), ('aspect_ratio', C.c_float), ('timing', Timing)]


class MD:
    def __init__(self, rom_path, workdir=None, core=CORE, audio=False):
        self.lib = C.CDLL(core)
        self.held = set()
        self.audio = bytearray() if audio else None
        self.sample_rate = 44100
        self.pixfmt = 0
        self.frame = None
        self.width = self.height = 0
        self.workdir = (workdir or os.path.dirname(os.path.abspath(rom_path))).encode()
        self._cb = [ENV(self._env), VIDEO(self._video), AUDIO(self._sample),
                    AUDIO_BATCH(self._batch), POLL(lambda: None), STATE(self._state)]
        self.lib.retro_set_environment(self._cb[0])
        self.lib.retro_set_video_refresh(self._cb[1])
        self.lib.retro_set_audio_sample(self._cb[2])
        self.lib.retro_set_audio_sample_batch(self._cb[3])
        self.lib.retro_set_input_poll(self._cb[4])
        self.lib.retro_set_input_state(self._cb[5])
        self.lib.retro_init()
        data = open(rom_path, 'rb').read()
        self._rom = C.create_string_buffer(data, len(data))
        info = GameInfo(rom_path.encode(), C.cast(self._rom, C.c_void_p), len(data), None)
        if not self.lib.retro_load_game(C.byref(info)):
            raise RuntimeError('the core did not load the ROM')
        self.lib.retro_get_memory_data.restype = C.c_void_p
        self.lib.retro_get_memory_size.restype = C.c_size_t
        av = AVInfo()
        self.lib.retro_get_system_av_info(C.byref(av))
        if av.timing.sample_rate > 0:
            self.sample_rate = int(round(av.timing.sample_rate))

    def _sample(self, left, right):
        if self.audio is not None:
            self.audio += struct.pack('<hh', left, right)

    def _batch(self, data, frames):
        if self.audio is not None and data:
            self.audio += C.string_at(data, frames * 4)     # (little-endian hosts only)
        return frames

    def save_wav(self, path, start=0):
        """The sound from byte offset START of .audio on, as a WAV file."""
        pcm = bytes(self.audio[start:])
        hdr = struct.pack('<4sI4s4sIHHIIHH4sI', b'RIFF', 36 + len(pcm), b'WAVE', b'fmt ', 16, 1, 2,
                          self.sample_rate, self.sample_rate * 4, 4, 16, b'data', len(pcm))
        open(path, 'wb').write(hdr + pcm)

    def _env(self, cmd, data):
        if cmd == RETRO_ENVIRONMENT_SET_PIXEL_FORMAT:
            self.pixfmt = C.cast(data, C.POINTER(C.c_int))[0]
            return True
        if cmd in (RETRO_ENVIRONMENT_GET_SYSTEM_DIRECTORY, RETRO_ENVIRONMENT_GET_SAVE_DIRECTORY):
            C.cast(data, C.POINTER(C.c_char_p))[0] = self.workdir
            return True
        if cmd == RETRO_ENVIRONMENT_GET_CAN_DUPE:
            C.cast(data, C.POINTER(C.c_bool))[0] = True
            return True
        return False

    def _video(self, data, w, h, pitch):
        if not data:
            return
        buf = C.string_at(data, pitch * h)
        rows = []
        for y in range(h):
            if self.pixfmt == PIXEL_XRGB8888:
                row = buf[y * pitch:y * pitch + w * 4]
                rows.append(bytes(b for i in range(0, len(row), 4) for b in (row[i + 2], row[i + 1], row[i])))
                continue
            row = buf[y * pitch:y * pitch + w * 2]
            out = bytearray()
            for i in range(0, len(row), 2):
                v = row[i] | row[i + 1] << 8
                if self.pixfmt == 2:      # RGB565
                    r, g, b = (v >> 11) & 31, (v >> 5) & 63, v & 31
                    out += bytes((r * 255 // 31, g * 255 // 63, b * 255 // 31))
                else:                     # 0RGB1555
                    r, g, b = (v >> 10) & 31, (v >> 5) & 31, v & 31
                    out += bytes((r * 255 // 31, g * 255 // 31, b * 255 // 31))
            rows.append(bytes(out))
        self.frame, self.width, self.height = rows, w, h

    def _state(self, port, device, index, button):
        if port != 0:
            return 0
        return 1 if button in self.held else 0

    def run_frame(self, buttons=()):
        self.held = {JOY[MD_TO_RETRO[b]] for b in buttons}
        self.lib.retro_run()

    def ram(self):
        """The 68000's work RAM ($FF0000-$FFFFFF) in 68000 byte order (the core
        keeps it as 16-bit words in the host's order)."""
        p = self.lib.retro_get_memory_data(RETRO_MEMORY_SYSTEM_RAM)
        n = self.lib.retro_get_memory_size(RETRO_MEMORY_SYSTEM_RAM)
        raw = C.string_at(p, n)
        out = bytearray(n)
        out[0::2], out[1::2] = raw[1::2], raw[0::2]
        return bytes(out)


def write_png(path, rows, w, h):
    raw = b''.join(b'\0' + r for r in rows)

    def chunk(t, d):
        return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xFFFFFFFF)
    open(path, 'wb').write(b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0))
                           + chunk(b'IDAT', zlib.compress(raw)) + chunk(b'IEND', b''))


def main():
    args = sys.argv[1:]
    rom, frames = args[0], int(args[1])
    shots, rams, script, core = {}, {}, {}, CORE
    wav, wav_from = None, 0
    i = 2
    while i < len(args):
        if args[i] == '--shot':
            f, p = args[i + 1].split(':', 1)
            shots[int(f)] = p
        elif args[i] == '--ram':
            f, p = args[i + 1].split(':', 1)
            rams[int(f)] = p
        elif args[i] == '--wav':
            wav = args[i + 1]
        elif args[i] == '--wav-from':
            wav_from = int(args[i + 1])
        elif args[i] == '--core':
            core = {'atgames': ATGAMES_CORE}.get(args[i + 1], args[i + 1])
        elif args[i] == '--input':
            for line in open(args[i + 1]):
                w = line.split()
                if w and not w[0].startswith('#'):
                    script[int(w[0])] = [] if w[1:] == ['-'] else w[1:]
        i += 2
    md = MD(rom, core=core, audio=wav is not None)
    held = []
    start = 0
    for f in range(frames):
        held = script.get(f, held)
        if f == wav_from:
            start = len(md.audio or b'')
        md.run_frame(held)
        if f in shots and md.frame:
            write_png(shots[f], md.frame, md.width, md.height)
        if f in rams:
            open(rams[f], 'wb').write(md.ram())
    if wav:
        md.save_wav(wav, start)
    print(f'{frames} frames run; last picture {md.width}x{md.height}')


if __name__ == '__main__':
    main()
