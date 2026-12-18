.file "_F_080A2F04.S"
.thumb
F_080A2F04:
    push	{r4, lr}
    add	r3, r0, #0
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
.L_skip:
    add	r3, r0, #0
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000E0FF
    and	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    movs	r4, #232
    lsl	r4, r4, #5
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =RoomState
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrh	r1, [r2, #18]
    sub	r0, r1, r0
    strh	r0, [r2, #18]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_2
    movs	r1, #0
.L_skip_2:
    strh	r1, [r2, #18]
    movs	r4, #18
    ldrsh	r0, [r2, r4]
    lsl	r0, r0, #4
    add	r1, r3, #0
    bl	BiosDiv
    ldr	r3, =REG_BLDALPHA
    lsl	r2, r0, #24
    lsr	r2, r2, #24
    movs	r1, #16
    sub	r1, r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r2, r1
    strh	r2, [r3, #0]
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
