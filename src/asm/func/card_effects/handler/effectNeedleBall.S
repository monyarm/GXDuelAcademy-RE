.file "effectNeedleBall.S"
.thumb
EffectNeedleBall:
    push	{r4, r5, lr}
    sub	sp, #128
    add	r4, r0, #0
    ldrb	r2, [r4, #0]
    movs	r5, #1
    add	r0, r5, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    ldr	r3, =Duelist
    ldr	r1, [r3, #0]
    ldr	r0, =0x000003E7
    cmp	r1, r0
    bhi	.L_skip_2
    ldr	r1, =DUELIST_SIZE
    add	r0, r3, r1
    ldr	r0, [r0, #0]
    movs	r1, #250
    lsl	r1, r1, #3
    cmp	r0, r1
    bls	.L_skip_2
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    bl	PayLifePoints
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    sub	r0, r5, r0
    movs	r1, #250
    lsl	r1, r1, #2
    bl	InflictDamage
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_3
    cmp	r0, #128
    bne	.L_skip_2
    ldr	r1, =str_will_you_pay_6_d_7_lp
    movs	r2, #250
    lsl	r2, r2, #3
    mov	r0, sp
    bl	ReplaceNumberInTemplate
    mov	r0, sp
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_5
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r1, #70
    bl	PayLifePoints
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    sub	r0, r5, r0
    movs	r1, #250
    lsl	r1, r1, #2
    bl	InflictDamage
.L_skip_5:
    movs	r0, #126
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_4:
    add	sp, #128
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
