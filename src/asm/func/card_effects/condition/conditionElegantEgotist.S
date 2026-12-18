.file "conditionElegantEgotist.S"
.thumb
ConditionElegantEgotist:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    mov	sl, r0
    str	r1, [sp, #8]
    movs	r7, #0
    bl	ConditionOnSummon
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =CARD_HARPIE_LADY
    movs	r5, #14
    str	r5, [sp, #0]
    str	r7, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r4, r0, #0
    ldr	r0, =CARD_CYBER_HARPIE_LADY
    str	r5, [sp, #0]
    str	r7, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    mov	r9, r0
    ldr	r0, =CARD_HARPIE_LADY_1
    str	r5, [sp, #0]
    str	r7, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    mov	r8, r0
    ldr	r0, =CARD_HARPIE_LADY_2
    str	r5, [sp, #0]
    str	r7, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r6, r0, #0
    ldr	r0, =CARD_HARPIE_LADY_3
    str	r5, [sp, #0]
    str	r7, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r4, r9
    add	r4, r8
    add	r4, r4, r6
    cmn	r4, r0
    beq	.L_skip
    mov	r0, sl
    ldr	r1, [sp, #8]
    bl	ConditionDeckHasMatch
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
