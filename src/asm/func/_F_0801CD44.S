.file "_F_0801CD44.S"
.thumb
F_0801CD44:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r6, =UnkRam_020214E0
    ldrh	r0, [r6, #2]
    movs	r1, #128
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r4, r1, #23
    mov	r8, r4
    movs	r5, #127
    and	r5, r0
    add	r7, r5, #0
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #2
    bl	ClearCardFlag
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #3
    bl	ClearCardFlag
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #15
    bl	ClearCardFlag
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #16
    bl	ClearCardFlag
    movs	r0, #1
    ldrh	r1, [r6, #4]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #1
    bl	SetCardFlag
.L_skip:
    movs	r0, #2
    ldrh	r2, [r6, #4]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #2
    bl	SetCardFlag
.L_skip_2:
    movs	r0, #4
    ldrh	r1, [r6, #4]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #3
    bl	SetCardFlag
.L_skip_3:
    movs	r0, #8
    ldrh	r2, [r6, #4]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #15
    bl	SetCardFlag
.L_skip_4:
    movs	r0, #16
    ldrh	r1, [r6, #4]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #16
    bl	SetCardFlag
.L_skip_5:
    mov	r0, r8
    add	r1, r7, #0
    movs	r2, #12
    bl	ClearCardFlag
    mov	r0, r8
    add	r1, r7, #0
    movs	r2, #8
    bl	SetCardFlag
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r6, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
