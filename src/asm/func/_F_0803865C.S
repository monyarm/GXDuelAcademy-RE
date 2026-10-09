.file "_F_0803865C.S"
.thumb
    push	{r4, lr}
    add	r3, r0, #0
    add	r4, r1, #0
    ldr	r2, =PlayerDuelData
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r0, =0x00002B08
    mul	r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip
    add	r0, r3, #0
    add	r1, r4, #0
    bl	F_080317F8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
