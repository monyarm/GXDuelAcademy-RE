.file "conditionFaceUpMonster.S"
.thumb
ConditionFaceUpMonster:
@ name: low confidence, shared by Book of Moon; Inferno Hammer; Tsukuyomi
    push	{lr}
    sub	sp, #8
    ldr	r0, =0x0000135D
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	sp, #8
    pop	{r1}
    bx	r1
