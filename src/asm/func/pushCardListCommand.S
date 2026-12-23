.file "pushCardListCommand.S"
.thumb
PushCardListCommand:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	ip, r3
    ldr	r3, =CardListQueue
    movs	r0, #2
    ldrb	r1, [r3, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r0, [r3, #0]
    lsl	r4, r0, #13
    lsr	r1, r4, #24
    add	r2, r1, #1
    add	r0, r2, #0
    asr	r0, r0, #5
    lsl	r0, r0, #5
    sub	r0, r2, r0
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldrh	r1, [r3, #0]
    lsl	r0, r1, #21
    lsr	r0, r0, #24
    cmp	r2, r0
    beq	.L_return
    lsr	r0, r4, #24
    lsl	r0, r0, #3
    add	r0, r0, r3
    strb	r5, [r0, #4]
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    lsl	r0, r0, #3
    add	r0, r0, r3
    strh	r6, [r0, #6]
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    lsl	r0, r0, #3
    add	r0, r0, r3
    strh	r7, [r0, #8]
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    lsl	r0, r0, #3
    add	r0, r0, r3
    mov	r1, ip
    strh	r1, [r0, #10]
    movs	r1, #255
    and	r1, r2
    lsl	r1, r1, #11
    ldr	r0, [r3, #0]
    ldr	r2, =0xFFF807FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
