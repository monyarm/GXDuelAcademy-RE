.file "_F_080BBDD8.S"
.thumb
F_080BBDD8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r7, [r0, #0]
    cmp	r7, #0
    beq	.L_skip
    movs	r0, #204
    lsl	r0, r0, #1
    add	r2, r7, r0
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, [r7, #0]
    movs	r1, #8
    and	r0, r1
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_3
    movs	r1, #10
.L_skip_3:
    strh	r1, [r7, #24]
    movs	r0, #1
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_2:
    ldrh	r2, [r7, #24]
    sub	r2, #1
    strh	r2, [r7, #24]
    lsl	r0, r2, #16
    asr	r3, r0, #16
    cmp	r3, #0
    ble	.L_skip_4
    movs	r0, #24
    ldrsh	r1, [r7, r0]
    ldr	r0, =0x0000FFFE
    cmp	r1, r0
    bgt	.L_skip_5
.L_skip_4:
    add	r0, r2, #0
    cmp	r3, #0
    bge	.L_skip_6
    movs	r0, #0
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r1, #1
    neg	r1, r1
    add	r0, r1, #0
.L_skip_6:
    strh	r0, [r7, #24]
    ldr	r1, [r7, #0]
    movs	r0, #6
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_7
    cmp	r1, #4
    bne	.L_skip_7
    ldrb	r5, [r7, #16]
    ldrh	r0, [r7, #16]
    lsr	r6, r0, #8
    ldrb	r4, [r7, #18]
    ldrh	r1, [r7, #18]
    lsr	r1, r1, #8
    mov	r8, r1
    movs	r1, #24
    ldrsh	r0, [r7, r1]
    mul	r0, r4
    movs	r1, #10
    bl	BiosDiv
    sub	r4, r4, r0
    ldrb	r1, [r7, #18]
    sub	r0, r1, r4
    lsr	r0, r0, #1
    add	r5, r5, r0
    lsl	r5, r5, #24
    lsr	r5, r5, #24
    lsl	r6, r6, #8
    orr	r5, r6
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    mov	r0, r8
    lsl	r0, r0, #8
    orr	r4, r0
    lsl	r4, r4, #16
    orr	r5, r4
    add	r0, r5, #0
    movs	r1, #2
    movs	r2, #1
    bl	F_080BB8C0
.L_skip_7:
    movs	r1, #24
    ldrsh	r0, [r7, r1]
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
