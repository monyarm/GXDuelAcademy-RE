.file "queueDuelCommand.S"
.thumb
QueueDuelCommand:
    push	{r4, lr}
    sub	sp, #256
    add	r3, r1, #0
    add	r4, r2, #0
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    mov	r0, sp
    strh	r2, [r0, #0]
    cmp	r4, #0
    ble	.L_skip_3
    add	r0, #2
    add	r1, r3, #0
    add	r2, r4, #0
    bl	LoadDataInWordChuncks
.L_skip_3:
    add	r1, r4, #2
    mov	r0, sp
    bl	EnqueueDuelPacket
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_skip_2:
    add	sp, #256
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
