.file "eventGoto3.S"
.thumb
@ Duplicate of EventGoto (unused event opcode 20).
EventGoto3:
    push	{lr}
    ldrh	r0, [r0, #0]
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
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
