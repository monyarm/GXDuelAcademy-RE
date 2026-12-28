.file "mod.S"
.thumb
@ stays asm: SDK BIOS call wrapper (swi; bx lr)
Mod:
    swi	6
.L_mod_remainder:
    add	r0, r1, #0
.L_mod_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
