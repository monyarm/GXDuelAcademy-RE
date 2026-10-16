.file "biosSqrt.S"
.thumb
@ stays asm: SDK BIOS call wrapper (swi; bx lr)
BiosSqrt:
    swi	8
    bx	lr
