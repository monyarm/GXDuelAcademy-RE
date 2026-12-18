.file "conditionSagesStone.S"
.thumb
ConditionSagesStone:
    push	{r4, r5, lr}
    sub	sp, #8
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, =0x0000129E
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r3, #1
    add	r2, r3, #0
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    str	r3, [sp, #4]
    movs	r1, #255
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #0
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionGraveyardHasMonster
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_skip_3:
    add	sp, #8
    pop	{r4, r5}
    pop	{r1}
    bx	r1
