#!/usr/bin/env python3
"""gpgx_atgames.py - build a Genesis Plus GX core that acts like an AtGames handheld.

    gpgx_atgames.py SOURCE_DIR OUT.so

SOURCE_DIR is Genesis Plus GX's source as Ubuntu packages it (apt-get source
libretro-genesisplusgx). A copy of it is changed so that, on NTSC, the
emulated VDP does what an AtGames Genesis handheld's does differently from a
Mega Drive (as measured by the FamiDrive-MD project; see NOTES.md):

- a frame is 246 lines (224 shown, 22 of VBlank) instead of 262;
- in VBlank the V counter reads $E0 (VBlank's first line), then $F4-$FF, then
  $7E or $7F (values of the visible screen) for VBlank's last 9 lines;
- the VBlank status flag stays on through the frame's last line and the
  screen's first.

Then the libretro core is built (make -f Makefile.libretro) and copied to
OUT.so. The port must run correctly on both this core and the packaged one.
"""

import os
import shutil
import subprocess
import sys


def edit(path, old, new, times=1):
    text = open(path, newline='').read()
    if '\r\n' in text:                        # the file's own line endings
        old, new = old.replace('\n', '\r\n'), new.replace('\n', '\r\n')
    if text.count(old) != times:
        sys.exit(f'gpgx_atgames.py: {path} does not look as expected; not changing it')
    open(path, 'w', newline='').write(text.replace(old, new))


def main():
    src, out = sys.argv[1], sys.argv[2]
    work = os.path.join(os.path.dirname(os.path.abspath(out)), 'gpgx-atgames-src')
    if os.path.exists(work):
        shutil.rmtree(work)
    shutil.copytree(src, work)
    vdp = os.path.join(work, 'core', 'vdp_ctrl.c')
    lr = os.path.join(work, 'libretro', 'libretro.c')

    # 1. 246 lines a frame on NTSC
    edit(vdp, 'lines_per_frame = vdp_pal ? 313: 262;', 'lines_per_frame = vdp_pal ? 313: 246;')
    edit(lr, 'lines_per_frame = vdp_pal ? 313 : 262;', 'lines_per_frame = vdp_pal ? 313 : 246;')

    # 2. the V counter in VBlank
    edit(vdp, """  /* VCounter overflow */
  if (vc > vc_max)
  {""", """  /* AtGames handheld (NTSC, 224 lines shown): after VBlank's first line
     ($E0) the counter reads $F4-$FF, then $7E/$7F for the last 9 lines */
  if (!vdp_pal && !interlaced && vc > 224)
  {
    int atg = (vc < 237) ? (0xF4 + vc - 225) : (0x7E + ((cycles >> 9) & 1));
    return data | ((atg & 0xff) << 8);
  }

  /* VCounter overflow */
  if (vc > vc_max)
  {""")

    # 3. the VBlank flag stays on into the screen's first line
    edit(vdp, """  /* Adjust cycle count relatively to start of line */
  cycles -= mcycles_vdp;

  /* Cycle-accurate VINT flag""", """  /* Adjust cycle count relatively to start of line */
  cycles -= mcycles_vdp;

  /* AtGames handheld: VBLANK flag on through the frame's last line and the
     screen's first */
  if (!vdp_pal && ((v_counter == lines_per_frame - 1) || (v_counter == 0)))
  {
    temp |= 0x08;
  }

  /* Cycle-accurate VINT flag""")

    r = subprocess.run(['make', '-f', 'Makefile.libretro', '-j4'], cwd=work,
                       capture_output=True, text=True)
    if r.returncode:
        sys.exit('build failed:\n' + r.stderr[-3000:])
    so = [f for f in os.listdir(work) if f.endswith('_libretro.so')]
    shutil.copy(os.path.join(work, so[0]), out)
    print(f'{out}: built from {src} with the AtGames changes')


if __name__ == '__main__':
    main()
