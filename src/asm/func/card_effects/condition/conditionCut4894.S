.file "conditionCut4894.S"
.thumb
ConditionCut4894:
@ used only by cut card 4894 (Curse of Fiend); names from the Konami card id (YGOPRODeck)
    push	{r4, lr}
    add	r4, r0, #0
    ldr	r1, =PlayerDuelData
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r0
    movs	r0, #28
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #4
    bne	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	F_08010BEC
    cmp	r0, #0
    bgt	.L_skip_2
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    bl	F_08010BEC
    cmp	r0, #0
    bgt	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
