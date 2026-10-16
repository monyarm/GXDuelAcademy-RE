.file "biosChecksumUnsigned.S"
.thumb
@ stays asm: SDK BIOS call wrapper (swi; bx lr)
BiosChecksumUnsigned:
    swi	13
    ldr	r1, F_080F2218
F_080F2210:
    sub	r0, r0, r1
    movs	r1, #1
    and	r0, r1
    bx	lr
F_080F2218:
    .word 0xBAAE187F
