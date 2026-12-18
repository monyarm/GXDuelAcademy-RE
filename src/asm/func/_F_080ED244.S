.file "_F_080ED244.S"
.thumb
F_080ED244:
    push	{r4, r5, lr}
    movs	r5, #0
    ldr	r4, =UnkRam_03002F10
    ldrh	r0, [r4, #32]
    sub	r0, #1
    strh	r0, [r4, #32]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip
    movs	r1, #0
.L_skip:
    strh	r1, [r4, #32]
    movs	r1, #208
    movs	r2, #32
    ldrsh	r0, [r4, r2]
    mul	r0, r1
    movs	r1, #30
    bl	BiosDiv
    add	r2, r0, #0
    add	r2, #32
    add	r0, r4, #4
    ldrh	r1, [r4, #34]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r3, #224
    lsl	r3, r3, #13
    orr	r2, r3
    bl	F_080A8310
    movs	r1, #32
    ldrsh	r0, [r4, r1]
    cmp	r0, #0
    bne	.L_skip_2
    movs	r5, #1
.L_skip_2:
    add	r0, r5, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
