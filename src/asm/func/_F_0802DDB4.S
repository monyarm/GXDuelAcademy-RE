.file "_F_0802DDB4.S"
.thumb
    push	{r4, lr}
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =str_select_spell_card_to_discard_from_your_h
    bl	AskQuestion
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #3
    bl	F_080E6D88
.L_skip_3:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    push	{lr}
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    movs	r1, #1
    movs	r2, #1
    movs	r3, #0
    bl	F_08026AA4
    movs	r0, #1
    pop	{r1}
    bx	r1
