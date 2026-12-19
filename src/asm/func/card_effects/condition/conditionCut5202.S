.file "conditionCut5202.S"
.thumb
ConditionCut5202:
@ used only by cut card 5202 (Fairy Guardian); names from the Konami card id (YGOPRODeck)
    push	{r4, lr}
    add	r4, r0, #0
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    add	r2, r0, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00001452
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    bgt	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
