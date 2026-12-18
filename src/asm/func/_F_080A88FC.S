.file "_F_080A88FC.S"
.thumb
F_080A88FC:
    push	{lr}
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldr	r1, =REG_BLDCNT
    movs	r2, #253
    lsl	r2, r2, #6
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x0000060A
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .ltorg
