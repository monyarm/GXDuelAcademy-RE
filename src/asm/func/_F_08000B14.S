.file "_F_08000B14.S"
.thumb
F_08000B14:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    mov	r8, r1
    add	r4, r2, #0
    add	r6, r3, #0
    ldr	r5, [sp, #24]
    ldr	r0, =SysState
    movs	r1, #236
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r7, [r0, #0]
    add	r0, r7, #0
    movs	r1, #32
    bl	CallsFastClearMemory
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r7, #0]
    and	r0, r2
    strb	r0, [r7, #0]
    lsl	r4, r4, #2
    movs	r0, #3
    ldrh	r1, [r7, #0]
    and	r0, r1
    orr	r0, r4
    strh	r0, [r7, #0]
    movs	r0, #0
    strb	r6, [r7, #2]
    strb	r0, [r7, #3]
    movs	r0, #63
    and	r5, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r7, #4]
    and	r0, r2
    orr	r0, r5
    strb	r0, [r7, #4]
    lsl	r1, r0, #26
    lsr	r0, r1, #26
    cmp	r0, #1
    bls	.L_skip
    cmp	r0, #25
    bgt	.L_skip_2
.L_skip:
    lsr	r0, r1, #26
    cmp	r0, #1
    bls	.L_skip_3
    add	r1, r0, #0
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r1, #1
    b	.L_skip_4
.L_skip_2:
    movs	r1, #26
.L_skip_4:
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r7, #4]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r7, #4]
    movs	r1, #0
    movs	r0, #120
    strb	r0, [r7, #8]
    movs	r0, #80
    strb	r0, [r7, #9]
    ldr	r0, [sp, #28]
    strh	r0, [r7, #12]
    str	r1, [r7, #16]
    str	r1, [r7, #20]
    bl	F_08000230
    mov	r0, r8
    str	r0, [r7, #28]
    cmp	r0, #0
    beq	.L_return
    bl	SetTextCanvas
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    ldr	r0, =SysState
    movs	r1, #236
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    cmp	r2, #0
    beq	.L_return_2
    movs	r0, #3
    add	r1, r3, #0
    and	r1, r0
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    lsl	r1, r4, #6
    movs	r0, #63
    ldrh	r3, [r2, #4]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #4]
.L_return_2:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
