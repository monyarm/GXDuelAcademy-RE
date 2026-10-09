.file "cardSpecificConditionCheck.S"
.thumb
CardSpecificConditionCheck:
    push	{r4, lr}
    sub	sp, #16
    add	r4, r0, #0
    bl	EffectActivationGatekeeper
    cmp	r0, #0
    beq	.L_skip
    bl	F_0802D130
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r1, r4, #23
    lsr	r1, r1, #24
    mov	r2, sp
    bl	F_0805A5EC
    cmp	r0, #0
    bgt	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_skip_3
.L_skip_2:
    movs	r0, #1
.L_skip_3:
    add	sp, #16
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
