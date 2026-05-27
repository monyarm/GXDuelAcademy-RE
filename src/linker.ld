/* GBA ROM Linker Script */
MEMORY {
    ROM (rx) : ORIGIN = 0x08000000, LENGTH = 34M
    IWRAM (rwx) : ORIGIN = 0x03000000, LENGTH = 32K
    EWRAM (rwx) : ORIGIN = 0x02000000, LENGTH = 256K
}

SECTIONS {
    /* ROM sections */
    .text : {
        *(.rom)
        *(.text)
        *(.rodata)
        . = ALIGN(4);
    } >ROM

    /* Data that will be copied to IWRAM */
    .data : {
        __data_start = .;
        *(.data)
        . = ALIGN(4);
        __data_end = .;
    } >IWRAM AT>ROM
    __data_load = LOADADDR(.data);

    /* BSS section */
    .bss (NOLOAD) : {
        __bss_start = .;
        *(.bss)
        . = ALIGN(4);
        __bss_end = .;
    } >IWRAM

    /* Ensure 4-byte alignment for entire ROM */
    . = ALIGN(4);
    __rom_end = .;
}
