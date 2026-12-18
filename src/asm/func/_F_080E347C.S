.file "_F_080E347C.S"
.thumb
F_080E347C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r8, r2
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	ip, r3
    lsl	r2, r0, #16
    lsr	r7, r2, #16
    lsr	r2, r0, #16
    movs	r4, #255
    lsl	r4, r4, #8
    and	r4, r1
    lsl	r1, r1, #8
    ldr	r3, =0xFFFFFE00
    add	r0, r3, #0
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    ldr	r0, =SysState
    movs	r1, #222
    lsl	r1, r1, #1
    add	r6, r0, r1
    ldr	r3, [r6, #0]
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r3, r1
    ldrb	r1, [r0, #0]
    cmp	r1, #128
    beq	.L_return
    lsl	r1, r1, #3
    add	r1, r1, r3
    movs	r0, #255
    and	r2, r0
    orr	r4, r2
    strh	r4, [r1, #0]
    ldr	r0, =0x000001FF
    and	r0, r7
    orr	r0, r5
    mov	r2, ip
    orr	r0, r2
    strh	r0, [r1, #2]
    mov	r3, r8
    strh	r3, [r1, #4]
    ldr	r0, [r6, #0]
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
