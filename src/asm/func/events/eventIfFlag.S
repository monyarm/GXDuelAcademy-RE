.file "eventIfFlag.S"
.thumb
EventIfFlag:
    push	{r4, lr}
    ldrh	r1, [r0, #0]
    ldrh	r4, [r0, #2]
    add	r0, r1, #0
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_7
    add	r0, r4, #0
    bl	GetEventScript
    ldr	r1, =RoomState
    str	r0, [r1, #12]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_7:
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
