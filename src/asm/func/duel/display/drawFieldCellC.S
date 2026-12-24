.file "drawFieldCellC.S"
.thumb
DrawFieldCellC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #24
    lsl	r1, r1, #24
    lsr	r3, r1, #24
    mov	r8, r3
    lsl	r2, r2, #24
    lsr	r4, r2, #24
    lsr	r3, r0, #24
    lsr	r7, r4, #4
    movs	r0, #7
    and	r7, r0
    lsr	r5, r2, #26
    movs	r0, #3
    and	r5, r0
    lsr	r2, r2, #25
    mov	ip, r2
    movs	r0, #1
    and	r2, r0
    mov	ip, r2
    movs	r2, #1
    and	r2, r4
    lsr	r6, r1, #25
    mov	r0, r8
    cmp	r0, #1
    bls	.L_skip
    movs	r0, #8
    sub	r0, r0, r3
    cmp	r0, #0
    blt	.L_skip_2
    movs	r0, #8
    sub	r0, r0, r3
    b	.L_skip_3
.L_skip_2:
    add	r0, r3, #0
    sub	r0, #8
.L_skip_3:
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r3, r0, #0
.L_skip:
    movs	r0, #2
    mov	r1, r8
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #25
    mov	sl, r0
    movs	r0, #1
    mov	r9, r0
    and	r0, r1
    mov	r1, sl
    eor	r1, r0
    cmp	r1, #0
    beq	.L_skip_4
    cmp	r1, #1
    beq	.L_skip_5
    b	.L_return
.L_skip_4:
    cmp	r3, #1
    beq	.L_skip_6
    cmp	r3, #7
    beq	.L_skip_7
    movs	r0, #128
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_8
    lsl	r0, r2, #2
    add	r0, r0, r2
    add	r0, r3, r0
    add	r0, #38
    b	.L_skip_9
.L_skip_6:
    movs	r0, #128
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_10
    add	r1, r5, #0
    add	r1, #15
    add	r0, r6, #0
    movs	r2, #48
    bl	DrawStampC
    b	.L_return
.L_skip_10:
    add	r1, r5, #0
    add	r1, #15
    b	.L_skip_11
.L_skip_7:
    movs	r0, #128
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_12
    lsl	r0, r2, #1
    add	r0, r0, r2
.L_loop_2:
    add	r1, r0, r5
.L_loop:
    cmp	r7, #7
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_12:
    lsl	r1, r2, #1
    add	r1, r1, r2
    add	r1, r1, r5
    b	.L_skip_11
.L_skip_8:
    lsl	r1, r2, #2
    add	r1, r1, r2
    add	r1, r3, r1
    add	r1, #38
    b	.L_skip_15
.L_skip_5:
    cmp	r3, #7
    beq	.L_skip_16
    cmp	r3, #7
    bgt	.L_skip_17
    cmp	r3, #1
    beq	.L_skip_18
    b	.L_skip_19
.L_skip_17:
    cmp	r3, #8
    beq	.L_skip_20
    b	.L_skip_19
.L_skip_18:
    movs	r0, #128
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_21
    add	r1, r2, #0
    add	r1, #18
    add	r0, r6, #0
    movs	r2, #80
    bl	DrawStampC
    b	.L_return
.L_skip_21:
    add	r1, r2, #0
    add	r1, #18
    b	.L_skip_11
.L_skip_16:
    movs	r0, #128
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_22
    add	r1, r5, #6
    b	.L_loop
.L_skip_22:
    add	r1, r5, #6
    b	.L_skip_11
.L_skip_20:
    movs	r0, #128
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_23
    lsl	r0, r2, #1
    add	r0, r0, r2
    add	r0, #9
    b	.L_loop_2
.L_skip_23:
    lsl	r1, r2, #1
    add	r1, r1, r2
    add	r1, #9
    add	r1, r1, r5
    b	.L_skip_11
.L_skip_19:
    cmp	r7, #6
    bne	.L_skip_24
    movs	r0, #128
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_25
    add	r1, r3, #0
    add	r1, #48
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r6, #0
    movs	r2, #112
    bl	DrawStampC
    b	.L_return
.L_skip_25:
    add	r1, r3, #0
    add	r1, #48
.L_skip_15:
    lsl	r1, r1, #16
    lsr	r1, r1, #16
.L_skip_11:
    add	r0, r6, #0
    bl	ClearStampC
    b	.L_return
.L_skip_24:
    movs	r0, #128
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_26
    lsl	r0, r2, #2
    add	r0, r0, r2
    add	r0, #20
    mov	r2, ip
    lsl	r1, r2, #2
    add	r1, ip
    lsl	r1, r1, #1
    add	r0, r0, r1
    add	r0, r0, r3
    sub	r0, #2
.L_skip_9:
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    cmp	r7, #7
    beq	.L_skip_14
.L_skip_13:
    add	r0, r7, #1
    lsl	r2, r0, #4
    b	.L_skip_27
.L_skip_14:
    movs	r2, #0
.L_skip_27:
    add	r0, r6, #0
    bl	DrawStampC
    b	.L_return
.L_skip_26:
    lsl	r1, r2, #2
    add	r1, r1, r2
    add	r1, #20
    mov	r2, ip
    lsl	r0, r2, #2
    add	r0, ip
    lsl	r0, r0, #1
    add	r1, r1, r0
    add	r1, r1, r3
    sub	r1, #2
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r6, #0
    bl	ClearStampC
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
