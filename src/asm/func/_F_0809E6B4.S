.file "_F_0809E6B4.S"
.thumb
F_0809E6B4:
    push	{r4, lr}
    movs	r2, #0
    ldr	r3, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r4, r3, r0
    ldrb	r1, [r4, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_13
    strh	r2, [r3, #16]
    movs	r0, #1
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip_13:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r0, r2, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
