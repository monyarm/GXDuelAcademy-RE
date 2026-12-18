.file "_F_080E3500.S"
.thumb
F_080E3500:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	ip, r3
    movs	r3, #255
    lsl	r3, r3, #8
    and	r3, r2
    lsl	r2, r2, #8
    ldr	r1, =0xFFFFFE00
    add	r0, r1, #0
    and	r2, r0
    lsl	r2, r2, #16
    lsr	r4, r2, #16
    ldr	r0, =SysState
    movs	r2, #222
    lsl	r2, r2, #1
    add	r6, r0, r2
    ldr	r1, [r6, #0]
    movs	r2, #128
    lsl	r2, r2, #3
    add	r0, r1, r2
    ldrb	r2, [r0, #0]
    cmp	r2, #128
    beq	.L_return
    lsl	r2, r2, #3
    add	r2, r2, r1
    lsl	r0, r5, #16
    asr	r0, r0, #16
    movs	r1, #255
    and	r0, r1
    orr	r3, r0
    strh	r3, [r2, #0]
    lsl	r0, r7, #23
    lsr	r0, r0, #23
    orr	r0, r4
    strh	r0, [r2, #2]
    mov	r0, ip
    strh	r0, [r2, #4]
    ldr	r0, [r6, #0]
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
