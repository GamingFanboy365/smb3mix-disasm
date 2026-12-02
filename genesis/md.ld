/* md.ld - Genesis memory map: ROM from 0, work RAM at 0xFF0000. */
MEMORY
{
    rom (rx) : ORIGIN = 0x000000, LENGTH = 4M
    ram (rw) : ORIGIN = 0xFF0000, LENGTH = 0xFE00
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
