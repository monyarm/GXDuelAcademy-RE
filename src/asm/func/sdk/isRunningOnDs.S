.file "isRunningOnDs.S"
.thumb
@ stays asm: SDK BIOS call wrapper (swi; bx lr)
IsRunningOnDs:
    swi	13
    ldr	r1, =0xBAAE187F
    sub	r0, r0, r1
    movs	r1, #1
    and	r0, r1
    bx	lr
    .ltorg
