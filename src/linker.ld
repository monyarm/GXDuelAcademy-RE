/* GBA ROM linker script: every object in ROM order. An object is built from src/asm/PATH.S, tmp/generated/PATH.S or (C) tmp/generated/c/PATH.s; see the Makefile. */
MEMORY {
    ROM (rx) : ORIGIN = 0x08000000, LENGTH = 34M
    IWRAM (rwx) : ORIGIN = 0x03000000, LENGTH = 32K
    EWRAM (rwx) : ORIGIN = 0x02000000, LENGTH = 256K
}

SECTIONS {
    /* ROM sections */
    .text : {
        INCLUDE src/ld/boot.ld
        INCLUDE src/ld/code_08000000.ld
        INCLUDE src/ld/code_08020000.ld
        INCLUDE src/ld/code_08040000.ld
        INCLUDE src/ld/code_08060000.ld
        INCLUDE src/ld/code_08080000.ld
        INCLUDE src/ld/code_080A0000.ld
        INCLUDE src/ld/code_080C0000.ld
        INCLUDE src/ld/code_080E0000.ld
        INCLUDE src/ld/data_08000000.ld
        INCLUDE src/ld/data_08400000.ld
        INCLUDE src/ld/data_08600000.ld
        INCLUDE src/ld/data_08E00000.ld
        INCLUDE src/ld/data_09000000.ld
        INCLUDE src/ld/data_09200000.ld
        INCLUDE src/ld/data_09400000.ld
        INCLUDE src/ld/data_09600000.ld
    } >ROM =0
    ASSERT(SIZEOF(.text) <= 0x2000000, "ROM over 32 MiB: shorten the tail filler (tools/gen_filler.py) to make room for added data")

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
