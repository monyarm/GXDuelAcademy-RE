.file "biosRamReset.S"
.thumb
BiosRamReset:
    ldr	r3, =0x04000208
    movs	r2, #0
    strb	r2, [r3, #0]
    ldr	r3, =0x03007FFA
F_080F2224:
    movs	r2, #0
    strb	r2, [r3, #0]
    sub	r3, #250
    mov	sp, r3
    swi	1
    swi	0
    .ltorg
