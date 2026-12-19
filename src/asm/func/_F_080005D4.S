.file "_F_080005D4.S"
.thumb
F_080005D4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r1, =SysState
    movs	r2, #236
    lsl	r2, r2, #1
    add	r0, r1, r2
    ldr	r6, [r0, #0]
    cmp	r6, #0
    bne	.L_skip
    b	.L_return
.L_skip:
    ldrh	r2, [r6, #12]
    movs	r0, #1
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #30
    lsr	r0, r0, #29
    ldr	r1, =REG_BG0CNT
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    movs	r2, #248
    lsl	r2, r2, #5
    and	r2, r0
    lsl	r2, r2, #3
    ldrh	r4, [r6, #4]
    lsr	r0, r4, #6
    lsl	r0, r0, #1
    movs	r1, #192
    lsl	r1, r1, #19
    add	r0, r0, r1
    add	r4, r2, r0
    add	r5, r4, #0
    add	r5, #64
    ldrb	r1, [r6, #2]
    lsl	r0, r1, #28
    lsr	r7, r0, #16
    movs	r0, #4
    ldrb	r2, [r6, #25]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_return
.L_skip_4:
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #16
    lsr	r0, r2, #18
    ldrb	r3, [r6, #4]
    lsl	r1, r3, #26
    lsr	r1, r1, #25
    add	r1, #9
    add	r1, r1, r0
    mov	r8, r1
    ldrb	r0, [r6, #7]
    cmp	r0, #0
    beq	.L_skip_5
    lsr	r0, r2, #18
    add	r1, r0, #1
    orr	r0, r7
    strh	r0, [r4, #0]
    add	r4, #2
    add	r2, r1, #1
    orr	r1, r7
    strh	r1, [r4, #0]
    add	r4, #2
    add	r0, r2, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    orr	r2, r7
    strh	r2, [r5, #0]
    add	r5, #2
    orr	r0, r7
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    mov	r0, r8
    orr	r0, r7
    strh	r0, [r4, #0]
    add	r4, #2
    strh	r0, [r4, #0]
    add	r4, #2
    strh	r0, [r5, #0]
    add	r5, #2
.L_skip_6:
    strh	r0, [r5, #0]
    add	r5, #2
    ldr	r0, [r6, #20]
    cmp	r0, #0
    beq	.L_skip_7
    ldrh	r1, [r6, #0]
    lsr	r0, r1, #2
    add	r3, r0, #4
    add	r1, r3, #0
    mov	r0, r8
    orr	r0, r7
    strh	r0, [r4, #0]
    add	r4, #2
    strh	r0, [r5, #0]
    add	r5, #2
    add	r3, #1
    add	r2, r3, #0
    orr	r1, r7
    strh	r1, [r4, #0]
    add	r4, #2
    add	r0, r2, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r1, r3, #0
    orr	r2, r7
    strh	r2, [r4, #0]
    add	r4, #2
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    orr	r1, r7
    strh	r1, [r5, #0]
    add	r5, #2
    orr	r0, r7
    strh	r0, [r5, #0]
    add	r5, #2
    ldrh	r2, [r6, #0]
    lsr	r0, r2, #2
    add	r3, r0, #0
    add	r3, #8
    movs	r2, #0
    b	.L_skip_8
.L_loop:
    add	r0, r3, #0
    add	r1, r0, #1
    lsl	r1, r1, #16
    lsr	r3, r1, #16
    orr	r0, r7
    strh	r0, [r4, #0]
    add	r4, #2
    add	r2, #1
.L_skip_8:
    ldrb	r1, [r6, #4]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    sub	r0, #3
    cmp	r2, r0
    blt	.L_loop
    movs	r2, #0
    ldrb	r1, [r6, #4]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    sub	r0, #3
    add	r1, r4, #2
    mov	ip, r1
    cmp	r2, r0
    bge	.L_skip_9
.L_loop_2:
    add	r0, r3, #0
    add	r1, r0, #1
    lsl	r1, r1, #16
    lsr	r3, r1, #16
    orr	r0, r7
    strh	r0, [r5, #0]
    add	r5, #2
    add	r2, #1
    ldrb	r1, [r6, #4]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    sub	r0, #3
    cmp	r2, r0
    blt	.L_loop_2
    b	.L_skip_9
.L_skip_7:
    ldrh	r2, [r6, #0]
    lsr	r0, r2, #2
    add	r1, r0, #0
    add	r1, #8
    ldrb	r3, [r6, #4]
    lsl	r0, r3, #26
    movs	r2, #0
    cmp	r0, #0
    beq	.L_skip_10
.L_loop_3:
    add	r0, r1, #0
    add	r1, r0, #1
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    orr	r0, r7
    strh	r0, [r4, #0]
    add	r4, #2
    add	r2, #1
    ldrb	r3, [r6, #4]
    lsl	r0, r3, #26
    lsr	r0, r0, #26
    cmp	r2, r0
    blt	.L_loop_3
.L_skip_10:
    ldrb	r2, [r6, #4]
    lsl	r0, r2, #26
    movs	r2, #0
    add	r3, r4, #2
    mov	ip, r3
    cmp	r0, #0
    beq	.L_skip_9
.L_loop_4:
    add	r0, r1, #0
    add	r1, r0, #1
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    orr	r0, r7
    strh	r0, [r5, #0]
    add	r5, #2
    add	r2, #1
    ldrb	r3, [r6, #4]
    lsl	r0, r3, #26
    lsr	r0, r0, #26
    cmp	r2, r0
    blt	.L_loop_4
.L_skip_9:
    ldrb	r0, [r6, #6]
    sub	r0, #1
    ldrb	r1, [r6, #7]
    cmp	r1, r0
    bge	.L_skip_11
    ldrh	r2, [r6, #0]
    lsr	r1, r2, #2
    add	r0, r1, #1
    orr	r0, r7
    movs	r3, #128
    lsl	r3, r3, #3
    add	r2, r3, #0
    orr	r0, r2
    strh	r0, [r4, #0]
    add	r0, r1, #0
    orr	r0, r7
    orr	r0, r2
    mov	r4, ip
    strh	r0, [r4, #0]
    add	r1, #3
    sub	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    orr	r1, r7
    orr	r1, r2
    strh	r1, [r5, #0]
    orr	r0, r7
    orr	r0, r2
    b	.L_skip_12
.L_skip_11:
    add	r0, r7, #0
    mov	r1, r8
    orr	r0, r1
    strh	r0, [r4, #0]
    mov	r2, ip
    strh	r0, [r2, #0]
    strh	r0, [r5, #0]
.L_skip_12:
    strh	r0, [r5, #2]
    movs	r0, #4
    ldrb	r3, [r6, #25]
    orr	r0, r3
    strb	r0, [r6, #25]
    b	.L_return
.L_skip_3:
    movs	r4, #222
    lsl	r4, r4, #1
    add	r0, r1, r4
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_return
.L_skip_13:
    movs	r0, #0
    mov	r9, r0
    ldrb	r1, [r6, #25]
    movs	r0, #8
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    movs	r0, #12
    and	r0, r2
    cmp	r0, #4
    bne	.L_skip_14
    movs	r2, #128
    lsl	r2, r2, #5
    mov	r9, r2
.L_skip_14:
    ldr	r0, [r6, #20]
    cmp	r0, #0
    beq	.L_skip_15
    ldrb	r3, [r6, #4]
    lsl	r0, r3, #26
    lsr	r0, r0, #24
    ldrb	r4, [r6, #8]
    sub	r0, r4, r0
    b	.L_skip_16
.L_skip_15:
    ldrb	r2, [r6, #4]
    lsl	r0, r2, #26
    lsr	r0, r0, #24
    ldrb	r3, [r6, #8]
    sub	r0, r3, r0
.L_skip_16:
    add	r7, r0, #0
    sub	r7, #16
    ldrb	r0, [r6, #7]
    cmp	r0, #0
    beq	.L_skip_17
    ldrb	r4, [r6, #6]
    cmp	r0, r4
    bcs	.L_skip_17
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_18
    movs	r0, #8
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    neg	r0, r0
    asr	r2, r0, #31
    movs	r0, #128
    lsl	r0, r0, #2
    and	r2, r0
    b	.L_skip_19
.L_skip_18:
    mov	r2, r9
.L_skip_19:
    lsl	r0, r7, #16
    lsr	r0, r0, #16
    ldrb	r3, [r6, #9]
    lsl	r1, r3, #16
    orr	r0, r1
    movs	r1, #64
    orr	r2, r1
    lsl	r1, r2, #16
    lsr	r1, r1, #16
    ldrb	r4, [r6, #2]
    lsl	r2, r4, #12
    ldrb	r4, [r6, #3]
    lsl	r3, r4, #10
    orr	r2, r3
    ldrh	r4, [r6, #0]
    lsr	r3, r4, #2
    orr	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    bl	AddOamEntry
.L_skip_17:
    add	r7, #16
    ldr	r0, [r6, #20]
    cmp	r0, #0
    beq	.L_skip_20
    add	r7, #8
    lsl	r0, r7, #16
    lsr	r0, r0, #16
    ldrb	r2, [r6, #9]
    lsl	r1, r2, #16
    orr	r0, r1
    movs	r2, #64
    mov	r1, r9
    orr	r1, r2
    ldrb	r3, [r6, #2]
    lsl	r2, r3, #12
    ldrb	r4, [r6, #3]
    lsl	r3, r4, #10
    orr	r2, r3
    ldrh	r4, [r6, #0]
    lsr	r3, r4, #2
    add	r3, #2
    orr	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    bl	AddOamEntry
    ldrb	r1, [r6, #4]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    sub	r4, r0, #3
    add	r7, #16
    b	.L_skip_21
.L_skip_20:
    ldrb	r2, [r6, #4]
    lsl	r0, r2, #26
    lsr	r4, r0, #26
.L_skip_21:
    ldrh	r3, [r6, #0]
    lsr	r0, r3, #2
    add	r5, r0, #4
    cmp	r4, #3
    ble	.L_skip_22
    movs	r0, #129
    lsl	r0, r0, #7
    add	r1, r0, #0
    mov	r0, r9
    orr	r0, r1
    lsl	r0, r0, #16
    mov	r8, r0
.L_loop_5:
    lsl	r0, r7, #16
    lsr	r0, r0, #16
    ldrb	r2, [r6, #9]
    lsl	r1, r2, #16
    orr	r0, r1
    ldrb	r3, [r6, #2]
    lsl	r2, r3, #12
    ldrb	r3, [r6, #3]
    lsl	r1, r3, #10
    orr	r2, r1
    orr	r2, r5
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r3, r8
    lsr	r1, r3, #16
    bl	AddOamEntry
    add	r7, #32
    add	r0, r5, #4
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    sub	r4, #4
    cmp	r4, #3
    bgt	.L_loop_5
.L_skip_22:
    cmp	r4, #1
    ble	.L_skip_23
    movs	r1, #64
    mov	r0, r9
    orr	r0, r1
    lsl	r0, r0, #16
    mov	r8, r0
.L_loop_6:
    lsl	r0, r7, #16
    lsr	r0, r0, #16
    ldrb	r2, [r6, #9]
    lsl	r1, r2, #16
    orr	r0, r1
    ldrb	r3, [r6, #2]
    lsl	r2, r3, #12
    ldrb	r3, [r6, #3]
    lsl	r1, r3, #10
    orr	r2, r1
    orr	r2, r5
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r3, r8
    lsr	r1, r3, #16
    bl	AddOamEntry
    add	r7, #16
    add	r0, r5, #2
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    sub	r4, #2
    cmp	r4, #1
    bgt	.L_loop_6
.L_skip_23:
    cmp	r4, #0
    ble	.L_skip_24
    movs	r0, #128
    lsl	r0, r0, #8
    add	r1, r0, #0
    mov	r0, r9
    orr	r0, r1
    lsl	r0, r0, #16
    mov	r8, r0
.L_loop_7:
    lsl	r0, r7, #16
    lsr	r0, r0, #16
    ldrb	r2, [r6, #9]
    lsl	r1, r2, #16
    orr	r0, r1
    ldrb	r3, [r6, #2]
    lsl	r2, r3, #12
    ldrb	r3, [r6, #3]
    lsl	r1, r3, #10
    orr	r2, r1
    orr	r2, r5
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r3, r8
    lsr	r1, r3, #16
    bl	AddOamEntry
    add	r7, #8
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    sub	r4, #1
    cmp	r4, #0
    bgt	.L_loop_7
.L_skip_24:
    ldrb	r0, [r6, #6]
    sub	r0, #1
    ldrb	r4, [r6, #7]
    cmp	r4, r0
    bge	.L_return
    ldrb	r1, [r6, #25]
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_25
    movs	r0, #8
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    neg	r0, r0
    asr	r2, r0, #31
    movs	r0, #128
    lsl	r0, r0, #2
    and	r2, r0
    b	.L_skip_26
.L_skip_25:
    mov	r2, r9
.L_skip_26:
    lsl	r0, r7, #16
    lsr	r0, r0, #16
    ldrb	r3, [r6, #9]
    lsl	r1, r3, #16
    orr	r0, r1
    movs	r1, #64
    orr	r2, r1
    lsl	r1, r2, #16
    lsr	r1, r1, #16
    ldrb	r4, [r6, #2]
    lsl	r2, r4, #12
    ldrb	r4, [r6, #3]
    lsl	r3, r4, #10
    orr	r2, r3
    ldrh	r6, [r6, #0]
    lsr	r3, r6, #2
    orr	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r3, #128
    lsl	r3, r3, #5
    bl	F_080E347C
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
