.file "_F_080A14D0.S"
.thumb
F_080A14D0:
    push	{r4, lr}
    ldr	r4, =UnkRam_03002EC0
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrh	r1, [r4, #38]
    sub	r0, r1, r0
    strh	r0, [r4, #38]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip
    movs	r1, #0
.L_skip:
    strh	r1, [r4, #38]
    movs	r1, #38
    ldrsh	r0, [r4, r1]
    movs	r1, #20
    sub	r1, r1, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    movs	r1, #20
    bl	BiosDiv
    ldr	r1, =RoomState
    strh	r0, [r1, #6]
    movs	r1, #38
    ldrsh	r0, [r4, r1]
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
