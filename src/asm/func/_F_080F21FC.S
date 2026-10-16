.file "_F_080F21FC.S"
.thumb
@ stays asm: SDK BIOS call wrapper (swi; bx lr)
    swi	11
    bx	lr
