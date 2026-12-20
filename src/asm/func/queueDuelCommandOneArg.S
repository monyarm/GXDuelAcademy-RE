.file "queueDuelCommandOneArg.S"
.thumb
QueueDuelCommandOneArg:
    push	{lr}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    lsl	r1, r1, #16
    lsr	r3, r1, #16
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
    strh	r2, [r0, #0]
    strh	r3, [r0, #2]
    movs	r1, #4
    bl	EnqueueDuelPacket
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	sp, #4
    pop	{r1}
    bx	r1
