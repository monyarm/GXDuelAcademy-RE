.file "div.S"
.thumb
@ stays asm: SDK BIOS call wrapper (swi; bx lr)
Div:
    swi	6
    bx	lr
