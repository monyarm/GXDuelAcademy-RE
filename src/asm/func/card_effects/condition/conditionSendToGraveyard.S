.file "conditionSendToGraveyard.S"
.thumb
ConditionSendToGraveyard:
@ name: low confidence, shared by Emergency Provisions; Woodland Sprite
    push	{lr}
    sub	sp, #8
    ldr	r0, =CARD_BANISHER_OF_THE_LIGHT
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	sp, #8
    pop	{r1}
    bx	r1
