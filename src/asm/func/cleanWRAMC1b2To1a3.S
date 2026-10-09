.file "cleanWRAMC1b2To1a3.S"
.thumb
CleanWRAMC1b2To1a3:
    ldr	r0, =0x03000040
    movs	r2, #0
    movs	r1, #15
    movs	r3, #185
    lsl	r3, r3, #1
    add	r0, r0, r3
.L_loop:
    strh	r2, [r0, #0]
    sub	r0, #2
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    bx	lr
    .ltorg
