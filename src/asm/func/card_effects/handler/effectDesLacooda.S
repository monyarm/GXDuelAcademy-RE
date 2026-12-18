.file "effectDesLacooda.S"
.thumb
EffectDesLacooda:
    push	{lr}
    add	r2, r0, #0
    add	r3, r1, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    movs	r0, #0
    b	.L_return_4
.L_skip_17:
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_18
    add	r0, r2, #0
    add	r1, r3, #0
    bl	EffectDraw
    b	.L_skip_19
.L_skip_18:
    add	r0, r2, #0
    add	r1, r3, #0
    bl	EffectTurnFaceDown
.L_skip_19:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return_4:
    pop	{r1}
    bx	r1
    .hword 0x0000
