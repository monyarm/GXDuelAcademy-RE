.file "_F_080E4060.S"
.thumb
F_080E4060:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r7, r2, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #4]
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    str	r3, [sp, #8]
    ldr	r6, [r7, #4]
    ldrh	r0, [r7, #12]
    ldrh	r1, [r7, #10]
    cmp	r0, r1
    bcc	.L_skip
    add	r0, r7, #0
    bl	StartTileMovie
    b	.L_skip_2
.L_skip:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r1, #64
    orr	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r6, #0]
    add	r6, #2
    strh	r0, [r7, #16]
    movs	r5, #0
    cmp	r5, r0
    blt	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r2, =SysState
    movs	r4, #222
    lsl	r4, r4, #1
    add	r2, r2, r4
    mov	sl, r2
.L_loop_2:
    ldrh	r0, [r6, #0]
    add	r6, #2
    mov	ip, r0
    ldrh	r2, [r6, #0]
    add	r6, #2
    ldrh	r0, [r6, #0]
    mov	r8, r0
    add	r6, #2
    mov	r4, sl
    ldr	r1, [r4, #0]
    lsl	r3, r5, #3
    add	r1, r1, r3
    movs	r0, #33
    neg	r0, r0
    ldrb	r4, [r1, #1]
    and	r0, r4
    strb	r0, [r1, #1]
    mov	r0, sl
    ldr	r1, [r0, #0]
    add	r1, r1, r3
    lsl	r2, r2, #16
    asr	r2, r2, #16
    ldr	r4, [sp, #0]
    lsl	r0, r4, #16
    asr	r0, r0, #16
    add	r2, r2, r0
    ldr	r4, =0x000001FF
    add	r0, r4, #0
    and	r2, r0
    ldr	r0, =0xFFFFFE00
    ldrh	r4, [r1, #2]
    and	r0, r4
    orr	r0, r2
    strh	r0, [r1, #2]
    mov	r1, sl
    ldr	r0, [r1, #0]
    add	r0, r0, r3
    ldr	r4, [sp, #4]
    add	r4, r8
    strb	r4, [r0, #0]
    mov	r2, ip
    ldr	r1, [r7, #0]
    add	r1, #32
    ldrh	r0, [r1, #0]
    add	r1, #2
    lsl	r0, r0, #2
    add	r1, r1, r0
    mov	r8, r3
    add	r5, #1
    mov	r9, r5
.L_loop:
    ldrh	r0, [r1, #0]
    add	r1, #2
    add	r4, r0, #0
    lsl	r0, r4, #5
    add	r1, r1, r0
    sub	r2, #1
    movs	r0, #1
    neg	r0, r0
    cmp	r2, r0
    bne	.L_loop
    ldr	r1, =SysState
    movs	r2, #222
    lsl	r2, r2, #1
    add	r5, r1, r2
    ldr	r2, [r5, #0]
    mov	r3, r8
    add	r2, r2, r3
    mov	r1, ip
    mul	r1, r4
    ldrh	r4, [r7, #8]
    add	r1, r4, r1
    ldr	r4, =0x000003FF
    add	r0, r4, #0
    and	r1, r0
    ldr	r0, =0xFFFFFC00
    ldrh	r4, [r2, #4]
    and	r0, r4
    orr	r0, r1
    strh	r0, [r2, #4]
    ldr	r1, [r5, #0]
    add	r1, r1, r3
    movs	r0, #240
    ldrb	r2, [r1, #5]
    orr	r0, r2
    strb	r0, [r1, #5]
    ldr	r1, [r5, #0]
    add	r1, r1, r3
    movs	r0, #13
    neg	r0, r0
    ldrb	r4, [r1, #5]
    and	r0, r4
    strb	r0, [r1, #5]
    ldr	r0, [r7, #0]
    add	r0, #34
    mov	r2, ip
    lsl	r1, r2, #2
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
    .hword 0x0000   @ pad to 4-byte boundary before the pool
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
    add	r1, r1, r3
    movs	r0, #63
    ldrb	r4, [r1, #3]
    and	r0, r4
    b	.L_skip_11
.L_skip_5:
    ldr	r0, [r5, #0]
    add	r0, r0, r3
    movs	r1, #63
    ldrb	r2, [r0, #3]
    and	r1, r2
    movs	r2, #64
    b	.L_skip_12
.L_skip_9:
    ldr	r0, [r5, #0]
    add	r0, r0, r3
    movs	r1, #63
    ldrb	r4, [r0, #3]
    and	r1, r4
    movs	r2, #128
.L_skip_12:
    orr	r1, r2
    strb	r1, [r0, #3]
    b	.L_skip_8
.L_skip_10:
    ldr	r1, [r5, #0]
    add	r1, r8
    movs	r0, #192
    ldrb	r2, [r1, #3]
    orr	r0, r2
.L_skip_11:
    strb	r0, [r1, #3]
.L_skip_8:
    mov	r5, r9
    ldrh	r4, [r7, #16]
    cmp	r5, r4
    bge	.L_skip_4
    b	.L_loop_2
.L_skip_4:
    ldr	r0, [sp, #8]
    cmp	r0, #0
    beq	.L_skip_2
    str	r6, [r7, #4]
    ldrh	r0, [r7, #12]
    add	r0, #1
    strh	r0, [r7, #12]
.L_skip_2:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
