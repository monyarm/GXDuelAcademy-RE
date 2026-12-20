.file "effectCoinTossDestroy.S"
.thumb
EffectCoinTossDestroy:
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    bl	F_08018850
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #22
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r0, =Duelist
    ldr	r2, =UnkRam_020278A6 - Duelist
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bls	.L_skip_3
    add	r0, r4, #0
    bl	EffectDestroyTarget
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #126
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
