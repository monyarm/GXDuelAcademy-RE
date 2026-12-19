.file "sqrt.S"
.thumb
@ stays asm: SDK BIOS call wrapper (swi; bx lr)
Sqrt:
    swi	8
    bx	lr
