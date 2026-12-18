.file "conditionMonsterReborn.S"
.thumb
ConditionMonsterReborn:
    push	{r4, r5, lr}
    sub	sp, #8
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, =0x000012FB
    movs	r3, #132
    lsl	r3, r3, #3
    movs	r1, #131
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionGraveyardHasMonster
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	sp, #8
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
