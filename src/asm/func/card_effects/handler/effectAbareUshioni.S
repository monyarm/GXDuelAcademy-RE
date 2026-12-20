.file "effectAbareUshioni.S"
.thumb
EffectAbareUshioni:
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip_5
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    bl	F_08018850
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #21
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    movs	r0, #127
    b	.L_return_2
    .ltorg
.L_skip_5:
    ldr	r0, =Duelist
    ldr	r1, =UnkRam_020278A6 - Duelist
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_6
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #250
    lsl	r1, r1, #2
    bl	InflictDamage
    b	.L_skip_4
    .ltorg
.L_skip_6:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #2
    bl	InflictDamage
.L_skip_4:
    movs	r0, #0
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
