.file "_F_080BD20C.S"
.thumb
F_080BD20C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    cmp	r6, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r3, #204
    lsl	r3, r3, #1
    add	r2, r6, r3
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, [r6, #0]
    movs	r1, #8
    and	r0, r1
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_4
    movs	r1, #10
.L_skip_4:
    strh	r1, [r6, #24]
    movs	r0, #1
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
.L_skip_3:
    ldrh	r2, [r6, #24]
    sub	r2, #1
    strh	r2, [r6, #24]
    lsl	r0, r2, #16
    asr	r3, r0, #16
    cmp	r3, #0
    ble	.L_skip_5
    movs	r0, #24
    ldrsh	r1, [r6, r0]
    ldr	r0, =0x0000FFFE
    cmp	r1, r0
    bgt	.L_skip_6
.L_skip_5:
    add	r0, r2, #0
    cmp	r3, #0
    bge	.L_skip_7
    movs	r0, #0
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r1, #1
    neg	r1, r1
    add	r0, r1, #0
.L_skip_7:
    strh	r0, [r6, #24]
    ldr	r1, [r6, #0]
    movs	r0, #6
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_8
    cmp	r1, #4
    bne	.L_skip_8
    ldrb	r2, [r6, #16]
    mov	r8, r2
    ldrh	r3, [r6, #16]
    lsr	r3, r3, #8
    str	r3, [sp, #0]
    ldrb	r0, [r6, #18]
    mov	r9, r0
    ldrh	r1, [r6, #18]
    lsr	r1, r1, #8
    str	r1, [sp, #4]
    movs	r2, #24
    ldrsh	r0, [r6, r2]
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    movs	r1, #10
    bl	BiosDiv
    add	r7, r0, #0
    mov	r1, r9
    sub	r0, r1, r7
    lsr	r0, r0, #1
    add	r0, r8
    mov	sl, r0
    mov	r2, sl
    add	r2, r2, r7
    str	r2, [sp, #8]
    ldrb	r3, [r6, #18]
    cmp	r7, r3
    bcs	.L_skip_9
    ldr	r0, [sp, #0]
    lsl	r5, r0, #8
    mov	r0, r8
    orr	r0, r5
    mov	r2, sl
    mov	r3, r8
    sub	r1, r2, r3
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    ldr	r2, [sp, #4]
    lsl	r4, r2, #8
    orr	r1, r4
    lsl	r1, r1, #16
    orr	r0, r1
    movs	r1, #0
    movs	r2, #0
    bl	F_080BB8C0
    ldr	r3, [sp, #8]
    lsl	r0, r3, #24
    lsr	r0, r0, #24
    orr	r0, r5
    mov	r1, r8
    add	r1, r9
    sub	r1, r1, r3
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    orr	r1, r4
    lsl	r1, r1, #16
    orr	r0, r1
    movs	r1, #0
    movs	r2, #0
    bl	F_080BB8C0
.L_skip_9:
    cmp	r7, #0
    beq	.L_skip_8
    mov	r1, sl
    lsl	r0, r1, #24
    lsr	r0, r0, #24
    ldr	r2, [sp, #0]
    lsl	r1, r2, #8
    orr	r0, r1
    lsl	r1, r7, #24
    lsr	r1, r1, #24
    ldr	r3, [sp, #4]
    lsl	r2, r3, #8
    orr	r1, r2
    lsl	r1, r1, #16
    orr	r0, r1
    movs	r1, #2
    movs	r2, #0
    bl	F_080BB8C0
.L_skip_8:
    movs	r1, #24
    ldrsh	r0, [r6, r1]
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #0
    b	.L_skip_10
.L_skip_2:
    movs	r0, #1
.L_skip_10:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
