.file "_F_080E282C.S"
.thumb
F_080E282C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	ip, r0
    add	r7, r1, #0
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r4, #63
    ldrh	r0, [r0, #0]
    and	r4, r0
    lsr	r0, r3, #16
    sub	r3, r3, r0
    lsl	r3, r3, #16
    lsl	r0, r0, #17
    lsr	r1, r0, #16
    add	r5, r1, #0
    lsr	r0, r3, #16
    cmp	r3, #0
    bge	.L_skip
    movs	r0, #0
.L_skip:
    cmp	r4, #31
    bgt	.L_skip_2
    lsl	r0, r0, #16
    asr	r3, r0, #16
    add	r0, r4, #0
    mul	r0, r1
    asr	r0, r0, #5
    add	r4, r3, r0
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    lsl	r0, r0, #16
    asr	r0, r0, #16
    add	r3, r0, r5
    add	r0, r4, #0
    sub	r0, #32
    mul	r0, r5
    cmp	r0, #0
    bge	.L_skip_4
    add	r0, #31
.L_skip_4:
    asr	r0, r0, #5
    sub	r4, r3, r0
.L_skip_3:
    cmp	r2, #0
    beq	.L_return
    movs	r0, #31
    mov	r8, r0
    movs	r6, #31
    add	r5, r2, #0
.L_loop:
    ldrh	r1, [r7, #0]
    add	r0, r6, #0
    and	r0, r1
    mul	r0, r4
    cmp	r0, #0
    bge	.L_skip_5
    add	r0, #255
.L_skip_5:
    lsl	r0, r0, #8
    lsr	r3, r0, #16
    lsl	r1, r1, #16
    lsr	r0, r1, #21
    mov	r2, r8
    and	r0, r2
    mul	r0, r4
    cmp	r0, #0
    bge	.L_skip_6
    add	r0, #255
.L_skip_6:
    lsl	r0, r0, #8
    lsr	r2, r0, #16
    lsr	r0, r1, #26
    mov	r1, r8
    and	r0, r1
    mul	r0, r4
    cmp	r0, #0
    bge	.L_skip_7
    add	r0, #255
.L_skip_7:
    lsl	r0, r0, #8
    lsr	r0, r0, #16
    cmp	r3, #31
    bls	.L_skip_8
    movs	r3, #31
.L_skip_8:
    cmp	r2, #31
    bls	.L_skip_9
    movs	r2, #31
.L_skip_9:
    cmp	r0, #31
    bls	.L_skip_10
    movs	r0, #31
.L_skip_10:
    and	r0, r6
    lsl	r1, r0, #10
    and	r2, r6
    lsl	r0, r2, #5
    orr	r1, r0
    and	r3, r6
    orr	r1, r3
    mov	r2, ip
    strh	r1, [r2, #0]
    movs	r0, #2
    add	ip, r0
    add	r7, #2
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
