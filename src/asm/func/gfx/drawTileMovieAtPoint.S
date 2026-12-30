.file "drawTileMovieAtPoint.S"
.thumb
DrawTileMovieAtPoint:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r6, r2, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #4]
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    str	r3, [sp, #8]
    ldr	r0, [r6, #4]
    mov	ip, r0
    ldrh	r1, [r6, #12]
    ldrh	r2, [r6, #10]
    cmp	r1, r2
    bcc	.L_skip
    add	r0, r6, #0
    bl	StartTileMovie
    b	.L_skip_2
.L_skip:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r1, #64
    orr	r0, r1
    strh	r0, [r2, #0]
    mov	r3, ip
    ldrh	r0, [r3, #0]
    movs	r5, #2
    add	ip, r5
    strh	r0, [r6, #16]
    movs	r4, #0
    cmp	r4, r0
    blt	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =SysState
    movs	r1, #222
    lsl	r1, r1, #1
    add	r0, r0, r1
    mov	sl, r0
.L_loop_2:
    mov	r2, ip
    ldrh	r0, [r2, #0]
    add	r7, r0, #0
    movs	r3, #6
    add	ip, r3
    mov	r5, sl
    ldr	r1, [r5, #0]
    lsl	r3, r4, #3
    add	r1, r1, r3
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #1]
    and	r0, r2
    strb	r0, [r1, #1]
    ldr	r2, [r5, #0]
    add	r2, r2, r3
    ldr	r5, [sp, #0]
    lsl	r1, r5, #16
    asr	r1, r1, #16
    ldr	r0, =OBJ_ATTR1_X_MASK
    and	r1, r0
    ldr	r0, =~OBJ_ATTR1_X_MASK
    ldrh	r5, [r2, #2]
    and	r0, r5
    orr	r0, r1
    strh	r0, [r2, #2]
    mov	r1, sl
    ldr	r0, [r1, #0]
    add	r0, r0, r3
    mov	r2, sp
    ldrb	r2, [r2, #4]
    strb	r2, [r0, #0]
    add	r2, r7, #0
    ldr	r1, [r6, #0]
    add	r1, #32
    ldrh	r0, [r1, #0]
    add	r1, #2
    lsl	r0, r0, #2
    add	r1, r1, r0
    mov	r8, r3
    add	r4, #1
    mov	r9, r4
.L_loop:
    ldrh	r0, [r1, #0]
    add	r1, #2
    add	r3, r0, #0
    lsl	r0, r3, #5
    add	r1, r1, r0
    sub	r2, #1
    movs	r5, #1
    neg	r5, r5
    cmp	r2, r5
    bne	.L_loop
    ldr	r0, =SysState
    movs	r1, #222
    lsl	r1, r1, #1
    add	r5, r0, r1
    ldr	r2, [r5, #0]
    mov	r4, r8
    add	r2, r2, r4
    add	r1, r7, #0
    mul	r1, r3
    ldrh	r3, [r6, #8]
    add	r1, r3, r1
    ldr	r3, =OBJ_ATTR2_ID_MASK
    add	r0, r3, #0
    and	r1, r0
    ldr	r0, =~OBJ_ATTR2_ID_MASK
    ldrh	r3, [r2, #4]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #4]
    ldr	r1, [r5, #0]
    add	r1, r1, r4
    movs	r0, #240
    ldrb	r2, [r1, #5]
    orr	r0, r2
    strb	r0, [r1, #5]
    ldr	r1, [r5, #0]
    add	r1, r1, r4
    movs	r0, #13
    neg	r0, r0
    ldrb	r3, [r1, #5]
    and	r0, r3
    strb	r0, [r1, #5]
    ldr	r1, [r5, #0]
    add	r1, r1, r4
    movs	r2, #63
    add	r0, r2, #0
    ldrb	r3, [r1, #1]
    and	r0, r3
    strb	r0, [r1, #1]
    ldr	r0, [r6, #0]
    add	r0, #34
    lsl	r1, r7, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    add	r1, r0, #0
    movs	r0, #128
    lsl	r0, r0, #7
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_6
    cmp	r1, #0
    beq	.L_skip_7
    b	.L_skip_8
    .ltorg
.L_skip_6:
    movs	r0, #128
    lsl	r0, r0, #8
    cmp	r1, r0
    beq	.L_skip_9
    movs	r0, #192
    lsl	r0, r0, #8
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_8
.L_skip_7:
    ldr	r1, [r5, #0]
    add	r1, r1, r4
    add	r0, r2, #0
    ldrb	r5, [r1, #3]
    and	r0, r5
    b	.L_skip_11
.L_skip_5:
    ldr	r0, [r5, #0]
    add	r0, r0, r4
    add	r1, r2, #0
    ldrb	r2, [r0, #3]
    and	r1, r2
    movs	r2, #64
    b	.L_skip_12
.L_skip_9:
    ldr	r0, [r5, #0]
    add	r0, r0, r4
    add	r1, r2, #0
    ldrb	r3, [r0, #3]
    and	r1, r3
    movs	r2, #128
.L_skip_12:
    orr	r1, r2
    strb	r1, [r0, #3]
    b	.L_skip_8
.L_skip_10:
    ldr	r1, [r5, #0]
    add	r1, r8
    movs	r0, #192
    ldrb	r5, [r1, #3]
    orr	r0, r5
.L_skip_11:
    strb	r0, [r1, #3]
.L_skip_8:
    mov	r4, r9
    ldrh	r0, [r6, #16]
    cmp	r4, r0
    bge	.L_skip_4
    b	.L_loop_2
.L_skip_4:
    ldr	r1, [sp, #8]
    cmp	r1, #0
    beq	.L_skip_2
    mov	r2, ip
    str	r2, [r6, #4]
    ldrh	r0, [r6, #12]
    add	r0, #1
    strh	r0, [r6, #12]
.L_skip_2:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
