.file "conditionCut4592.S"
.thumb
ConditionCut4592:
@ used only by cut card 4592 (Greenkappa); names from the Konami card id (YGOPRODeck)
    push	{lr}
    sub	sp, #8
    movs	r3, #132
    lsl	r3, r3, #3
    movs	r0, #13
    str	r0, [sp, #0]
    movs	r0, #0
    str	r0, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    bl	ShowConfirmationPrompt
    movs	r1, #0
    cmp	r0, #1
    ble	.L_skip
    movs	r1, #1
.L_skip:
    add	r0, r1, #0
    add	sp, #8
    pop	{r1}
    bx	r1
