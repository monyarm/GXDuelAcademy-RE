.file "_F_0807A33C.S"
.thumb
    push	{r4, r5, lr}
    add	r2, r0, #0
    add	r5, r1, #0
    ldr	r0, =deck_pool_table
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    ldr	r4, [r0, #16]
    cmp	r4, #0
    beq	.L_return
    add	r0, r2, #0
    bl	F_0807A084
    cmp	r5, r0
    bge	.L_return
    lsl	r3, r5, #3
    add	r3, r3, r4
    ldrh	r0, [r3, #0]
    ldrh	r1, [r3, #2]
    ldrh	r2, [r3, #4]
    ldrh	r3, [r3, #6]
    bl	DrawDialogueText
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
