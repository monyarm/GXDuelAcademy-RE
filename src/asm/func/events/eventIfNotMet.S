.file "eventIfNotMet.S"
.thumb
EventIfNotMet:
    push	{r4, lr}
    ldrh	r3, [r0, #2]
    ldr	r2, =BaseMemoryAddr
    ldrh	r4, [r0, #0]
    lsl	r1, r4, #1
    add	r1, r1, r4
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldr	r0, =0x00004CEC
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #29
    cmp	r0, #0
    blt	.L_skip
    add	r0, r3, #0
    bl	GetEventScript
    ldr	r1, =RoomState
    str	r0, [r1, #12]
    movs	r2, #170
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #4
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
.L_skip:
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
