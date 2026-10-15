.file "createBinaryQuestion.S"
.thumb
CreateBinaryQuestion:
    push	{r4, r5, lr}
    add	r4, r1, #0
    add	r5, r2, #0
    bl	CreateQuestion
    cmp	r4, #0
    beq	.L_skip
    ldr	r0, =UnkRam_02027AD1
    add	r1, r4, #0
    bl	F_080E1E08
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =UnkRam_02027AD1
    ldr	r1, =str_yes
    bl	F_080E1E08
.L_skip_2:
    cmp	r5, #0
    beq	.L_skip_3
    ldr	r0, =UnkRam_02027CD1
    add	r1, r5, #0
    bl	F_080E1E08
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =UnkRam_02027CD1
    ldr	r1, =str_no
    bl	F_080E1E08
.L_skip_4:
    ldr	r0, =PromptState
    ldr	r1, =0x00000801
    add	r0, r0, r1
    movs	r1, #1
    strb	r1, [r0, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
