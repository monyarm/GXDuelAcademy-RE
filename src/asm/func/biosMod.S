.file "biosMod.S"
.thumb
@ stays asm: SDK BIOS call wrapper (swi; bx lr)
BiosMod:
    swi	6
F_080F2206:
    add	r0, r1, #0
F_080F2208:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
