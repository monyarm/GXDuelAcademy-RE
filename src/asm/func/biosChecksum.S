.file "biosChecksum.S"
.thumb
@ stays asm: SDK BIOS call wrapper (swi; bx lr)
BiosChecksum:
    swi	12
F_080F21FA:
    bx	lr
