.file "createQuestionMultiple.S"
.thumb
CreateQuestionMultiple:
    push	{r4, r5, r6, lr}
    add	r4, r1, #0
    add	r5, r2, #0
    add	r6, r3, #0
    bl	CreateQuestion
    cmp	r4, #0
    beq	.L_skip
    ldr	r0, =UnkRam_02027AD1
    add	r1, r4, #0
    bl	F_080E1E08
.L_skip:
    cmp	r5, #0
    beq	.L_skip_2
    ldr	r0, =UnkRam_02027CD1
    add	r1, r5, #0
    bl	F_080E1E08
.L_skip_2:
    cmp	r6, #0
    bne	.L_skip_3
    ldr	r0, =PromptState
    ldr	r1, =0x00000801
    add	r0, r0, r1
    movs	r1, #2
    strb	r1, [r0, #0]
    b	.L_return
    .ltorg
.L_skip_3:
    ldr	r4, =UnkRam_02027ED1
    add	r0, r4, #0
    add	r1, r6, #0
    bl	F_080E1E08
    movs	r0, #128
    lsl	r0, r0, #2
    add	r4, r4, r0
    movs	r0, #3
    strb	r0, [r4, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
