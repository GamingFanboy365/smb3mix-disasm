/* md.ld - Genesis memory map: ROM from 0, work RAM at 0xFF0000. */
MEMORY
{
    rom (rx) : ORIGIN = 0x000000, LENGTH = 4M
    /* NES RAM is at $FF8000-$FF87FF and its PRG RAM at $FFE000-$FFFFFF;
       the port's own variables go between them, where absolute short
       addressing reaches them; the 68000 stack is below $FF8000 */
    ram (rw) : ORIGIN = 0xFFFF8800, LENGTH = 0x5800
}
SECTIONS
{
    .text : {
        KEEP(*(.text.vectors))
        . = 0x100;
        KEEP(*(.text.header))
        . = 0x200;
        *(.text .text.*)
        *(.rodata .rodata.*)
        . = ALIGN(2);
        RomEnd = .;
    } > rom
    .bss (NOLOAD) : { *(.bss .bss.*) *(COMMON) } > ram
}
