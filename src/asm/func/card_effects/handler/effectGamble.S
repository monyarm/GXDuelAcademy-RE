.file "effectGamble.S"
.thumb
EffectGamble:
    push	{r4, r5, r6, lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_17
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_18
    cmp	r0, #128
    bne	.L_skip_17
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #21
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    movs	r0, #127
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r4, =Duelist
    ldr	r2, =UnkRam_020278A6 - Duelist
    add	r0, r4, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_19
    ldrb	r1, [r1, #0]
    lsl	r3, r1, #31
    lsr	r0, r3, #31
    ldr	r5, =DUELIST_SIZE
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r4
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r6, #63
    add	r0, r6, #0
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #4
    bhi	.L_skip_20
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r4
    ldrb	r2, [r1, #27]
    lsr	r3, r2, #7
    add	r2, r6, #0
    ldrb	r1, [r1, #28]
    and	r2, r1
    lsl	r2, r2, #1
    orr	r2, r3
    movs	r1, #5
    sub	r1, r1, r2
    bl	DrawCards
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #44
    cmp	r0, #0
    beq	.L_skip_21
    ldr	r1, =0x0000802C
.L_skip_21:
    add	r0, r1, #0
    movs	r1, #1
    movs	r2, #0
    bl	QueueActionParams
.L_skip_20:
    movs	r0, #10
    b	.L_return_2
    .ltorg
.L_skip_17:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
