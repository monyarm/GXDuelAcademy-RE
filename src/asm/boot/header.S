rom_header_start:
    b rom_header_end
    .incbin "nintendo_logo.bin"
    .ascii "YUGIOHGXDA" @ Game Title
    .byte 0x00, 0x00 @ null
rom_game_code:   @ the code reads the halfword at +2 and takes its high byte (the region letter)
    .ascii "BYGE" @ Game Code
    .ascii "A4" @ Maker Code
    .byte 0x96 @ Fixed Value (must be 0x96)
    .byte 0x00 @ Main Unit Value
    .byte 0x00 @ Device Type
    .space 7 @ Reserved Area (null bytes)
    .byte 0x00 @ Software Version
    .byte 0xbc @ Complement Checksum
    .space 2  @ Reserved Area (null bytes)
rom_header_end:
