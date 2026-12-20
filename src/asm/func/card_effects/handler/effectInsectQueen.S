.file "effectInsectQueen.S"
.thumb
EffectInsectQueen:
    push	{r4, lr}
    add	r4, r0, #0
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #60
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x0000803C
.L_skip_2:
    ldrh	r0, [r4, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	QueueActionParams
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r0, r1, #31
    add	r1, r0, #0
    movs	r2, #1
    movs	r3, #0
    bl	F_0806CA2C
    movs	r0, #100
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
