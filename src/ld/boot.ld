/* boot: objects in ROM order (INCLUDEd by src/linker.ld). SORT_BY_NAME(..._F_<prefix>*.o)
   matches an uninterrupted run of anonymous functions, whose names sort by address; a
   function given a real name must be listed on its own at its place. */
/* Cartridge header (0x00..0xBF): the ARM entry branch over it, then zeros that
   tools/gba-tools/gbafix fills after linking (Makefile GBAFIX_FLAGS): Nintendo logo
   (0x04), title (0xA0), game code (0xAC), maker (0xB0), fixed 0x96 (0xB2), device type
   (0xB4), version (0xBC), complement (0xBD).  The main unit code (0xB3) and reserved
   bytes stay zero; gbafix does not write them or the branch. */
tmp/obj/c/const_symbols.o(.rom)   /* empty: the const.inc equates, once */
rom_header_start = .;
LONG(0xEA000000 | ((rom_header_end - rom_header_start - 8) >> 2))   /* b rom_header_end */
rom_game_code = rom_header_start + 0xAC;   /* the code reads the halfword at +2 (high byte: region letter) */
. = rom_header_start + 0xC0;
rom_header_end = .;
tmp/obj/func/system/crt0.o(.rom)
