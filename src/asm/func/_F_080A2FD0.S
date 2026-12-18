.file "_F_080A2FD0.S"
.thumb
F_080A2FD0:
    push	{r4, lr}
    add	r3, r0, #0
    ldr	r1, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r4, r1, r0
    ldrb	r2, [r4, #0]
    movs	r0, #2
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldrh	r0, [r3, #0]
    strh	r0, [r1, #18]
    movs	r0, #2
    orr	r0, r2
    strb	r0, [r4, #0]
.L_skip:
    ldrh	r0, [r1, #18]
    sub	r0, #1
    strh	r0, [r1, #18]
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
