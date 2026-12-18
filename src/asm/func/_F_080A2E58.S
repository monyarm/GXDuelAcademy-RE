.file "_F_080A2E58.S"
.thumb
F_080A2E58:
    push	{r4, r5, r6, lr}
    add	r1, r0, #0
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
.L_skip:
    add	r1, r0, #0
    ldr	r4, =RoomState
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrh	r2, [r4, #18]
    sub	r0, r2, r0
    strh	r0, [r4, #18]
    add	r2, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_2
    movs	r2, #0
.L_skip_2:
    strh	r2, [r4, #18]
    movs	r3, #18
    ldrsh	r0, [r4, r3]
    lsl	r0, r0, #4
    bl	BiosDiv
    ldr	r2, =REG_BLDALPHA
    movs	r1, #16
    sub	r1, r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #0]
    movs	r1, #18
    ldrsh	r0, [r4, r1]
    cmp	r0, #0
    bne	.L_skip_3
    sub	r2, #82
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000E0FF
    and	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r5, #0
    add	r6, r4, #0
    add	r6, #20
.L_loop:
    lsl	r0, r5, #16
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	F_080019CC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_4
    strh	r0, [r6, #0]
    add	r0, r4, #0
    bl	F_08001990
.L_skip_4:
    add	r6, #2
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop
    bl	F_080A2DF0
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
