.file "biosDiv.S"
.thumb
@ stays asm: SDK BIOS call wrapper (swi; bx lr)
BiosDiv:
    swi	6
    bx	lr
