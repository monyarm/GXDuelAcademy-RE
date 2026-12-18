@ GBA cartridge header (0x00..0xBF).  Only the entry branch is assembled; the rest is
@ zero space that tools/gba-tools/gbafix fills after linking (Makefile GBAFIX_FLAGS):
@ the Nintendo logo, title YUGIOHGXDA, game code BYGE, maker A4, the fixed 0x96 byte,
@ device type 0, version 0 and the complement checksum.  gbafix does not write the main
@ unit code or the reserved bytes; they stay the zeros assembled here.
rom_header_start:
    b rom_header_end
    .space 0x9C          @ Nintendo logo
    .space 0x0C          @ game title
rom_game_code:   @ the code reads the halfword at +2 and takes its high byte (the region letter)
    .space 0x04          @ game code
    .space 0x02          @ maker code
    .space 0x01          @ fixed value 0x96
    .space 0x01          @ main unit code
    .space 0x01          @ device type
    .space 0x07          @ reserved
    .space 0x01          @ software version
    .space 0x01          @ complement checksum
    .space 0x02          @ reserved
rom_header_end:
