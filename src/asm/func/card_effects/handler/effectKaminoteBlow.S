.file "effectKaminoteBlow.S"
.thumb
EffectKaminoteBlow:
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_3
    add	r0, r4, #0
    bl	ConditionKaminoteBlow
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #1
    ldrb	r4, [r4, #0]
    and	r0, r4
    movs	r2, #54
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x00008036
.L_skip_4:
    ldr	r1, =0x000018CD
    add	r0, r2, #0
    movs	r2, #1
    bl	DrawDialogueNumber
.L_skip_3:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
