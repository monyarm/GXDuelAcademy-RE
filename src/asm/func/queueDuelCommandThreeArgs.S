.file "queueDuelCommandThreeArgs.S"
.thumb
QueueDuelCommandThreeArgs:
    push	{r4, r5, lr}
    sub	sp, #8
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    mov	r0, sp
    strh	r4, [r0, #0]
    strh	r5, [r0, #2]
    strh	r2, [r0, #4]
    strh	r3, [r0, #6]
    movs	r1, #8
    bl	EnqueueDuelPacket
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	sp, #8
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
