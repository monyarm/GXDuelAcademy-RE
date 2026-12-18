.file "_F_080ECE7C.S"
.thumb
F_080ECE7C:
    push	{r4, lr}
    ldr	r4, =UnkRam_03002E70
    ldrh	r0, [r4, #18]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    movs	r0, #10
    strh	r0, [r4, #12]
    b	.L_skip_6
.L_skip:
    ldrh	r0, [r4, #12]
    sub	r0, #1
    strh	r0, [r4, #12]
    movs	r0, #12
    ldrsh	r1, [r4, r0]
    movs	r0, #104
    mul	r0, r1
    movs	r1, #10
    bl	BiosDiv
    movs	r1, #240
    sub	r1, r1, r0
    strh	r1, [r4, #8]
    movs	r1, #12
    ldrsh	r0, [r4, r1]
    cmp	r0, #0
    bne	.L_skip_4
.L_skip_6:
    ldrh	r0, [r4, #18]
    add	r0, #1
    strh	r0, [r4, #18]
    b	.L_skip_4
.L_skip_5:
    movs	r0, #0
    strh	r0, [r4, #18]
    movs	r0, #1
    b	.L_return
.L_skip_4:
    ldr	r1, [r4, #0]
    ldrh	r0, [r4, #8]
    strh	r0, [r1, #0]
    ldr	r1, [r4, #4]
    ldrh	r0, [r4, #8]
    add	r0, #64
    strh	r0, [r1, #0]
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
