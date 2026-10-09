.file "replaceIntegerInTemplate.S"
.thumb
ReplaceIntegerInTemplate:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    add	r5, r0, #0
    add	r4, r1, #0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip
    movs	r3, #0
.L_loop_5:
    cmp	r0, #64
    bne	.L_skip_2
    ldrb	r0, [r4, #2]
    cmp	r0, #37
    bne	.L_skip_2
    ldrb	r0, [r4, #3]
    cmp	r0, #100
    bne	.L_skip_3
    strb	r3, [r5, #0]
    add	r4, #6
    b	.L_skip_4
.L_skip_3:
    sub	r0, #48
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bhi	.L_skip_2
    ldrb	r0, [r4, #4]
    cmp	r0, #100
    bne	.L_skip_2
    add	r0, r2, #0
    movs	r6, #0
    ldrb	r7, [r4, #3]
    add	r4, #7
    cmp	r2, #0
    ble	.L_skip_5
.L_loop:
    movs	r1, #10
    str	r2, [sp, #0]
    str	r3, [sp, #4]
    bl	F_080F240C
    add	r6, #1
    ldr	r2, [sp, #0]
    ldr	r3, [sp, #4]
    cmp	r0, #0
    bgt	.L_loop
.L_skip_5:
    add	r0, r7, #0
    sub	r0, #48
    cmp	r6, r0
    bge	.L_skip_6
    movs	r1, #32
    sub	r6, r0, r6
.L_loop_2:
    strb	r1, [r5, #0]
    add	r5, #1
    sub	r6, #1
    cmp	r6, #0
    bne	.L_loop_2
    b	.L_skip_6
.L_skip_2:
    ldrb	r0, [r4, #0]
    add	r1, r0, #0
    cmp	r1, #37
    bne	.L_skip_7
    ldrb	r0, [r4, #1]
    cmp	r0, #100
    bne	.L_skip_8
    strb	r3, [r5, #0]
    add	r4, #2
    b	.L_skip_4
.L_skip_8:
    sub	r0, #48
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bhi	.L_skip_7
    ldrb	r0, [r4, #2]
    cmp	r0, #100
    bne	.L_skip_7
    add	r0, r2, #0
    movs	r6, #0
    ldrb	r7, [r4, #1]
    add	r4, #3
    cmp	r2, #0
    ble	.L_skip_9
.L_loop_3:
    movs	r1, #10
    str	r2, [sp, #0]
    str	r3, [sp, #4]
    bl	F_080F240C
    add	r6, #1
    ldr	r2, [sp, #0]
    ldr	r3, [sp, #4]
    cmp	r0, #0
    bgt	.L_loop_3
.L_skip_9:
    add	r0, r7, #0
    sub	r0, #48
    cmp	r6, r0
    bge	.L_skip_6
    movs	r1, #32
    sub	r6, r0, r6
.L_loop_4:
    strb	r1, [r5, #0]
    add	r5, #1
    sub	r6, #1
    cmp	r6, #0
    bne	.L_loop_4
.L_skip_6:
    strb	r3, [r5, #0]
.L_skip_4:
    add	r0, r5, #0
    add	r1, r2, #0
    bl	StringConcatenateWithInt
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_080E1E20
    b	.L_skip
.L_skip_7:
    strb	r1, [r5, #0]
    add	r4, #1
    add	r5, #1
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loop_5
.L_skip:
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
