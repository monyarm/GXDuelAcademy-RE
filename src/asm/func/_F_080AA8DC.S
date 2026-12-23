.file "_F_080AA8DC.S"
.thumb
F_080AA8DC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r8, r0
    lsl	r1, r1, #16
    lsr	r3, r1, #16
    mov	ip, r3
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    lsl	r0, r7, #2
    add	r0, r8
    ldr	r0, [r0, #0]
    lsl	r1, r0, #21
    lsr	r4, r1, #21
    lsl	r1, r0, #13
    lsr	r1, r1, #24
    mov	r9, r1
    lsl	r0, r0, #11
    lsr	r6, r0, #30
    add	r5, r6, #0
    cmp	r3, #2
    beq	.L_skip
    cmp	r3, #2
    bgt	.L_skip_2
    cmp	r3, #1
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_2:
    mov	r0, ip
    cmp	r0, #3
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    add	r0, r4, #0
    bl	IsFusionMonster
    cmp	r0, #0
    bne	.L_return
    cmp	r6, r9
    beq	.L_return
    b	.L_skip_4
.L_skip:
    add	r0, r4, #0
    bl	IsFusionMonster
    cmp	r0, #0
    bne	.L_return
    cmp	r5, #0
    beq	.L_return
    b	.L_skip_4
.L_skip_5:
    add	r0, r4, #0
    bl	IsFusionMonster
    cmp	r0, #0
    beq	.L_return
    mov	r0, r8
    add	r1, r4, #0
    add	r2, r7, #0
    bl	AddFusionToCardGroups
    b	.L_return
.L_skip_4:
    mov	r0, r8
    add	r1, r4, #0
    add	r2, r7, #0
    bl	AddToCardGroups
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
