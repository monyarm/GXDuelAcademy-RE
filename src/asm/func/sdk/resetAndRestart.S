.file "resetAndRestart.S"
.thumb
@ stays asm: SDK BIOS call wrapper (swi; bx lr)
ResetAndRestart:
    ldr	r3, =REG_IME
    movs	r2, #0
    strb	r2, [r3, #0]
    ldr	r3, =UnkRam_03007FFA
.L_F_080F2224:
    movs	r2, #0
    strb	r2, [r3, #0]
    sub	r3, #250
    mov	sp, r3
    swi	1
    swi	0
    .ltorg
