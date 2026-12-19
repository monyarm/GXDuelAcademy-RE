.file "eventSwitch.S"
.thumb
EventSwitch:
    push	{r4, lr}
    ldrh	r2, [r0, #0]
    add	r3, r0, #2
    ldr	r1, =UnkRam_03002EC0
    movs	r4, #36
    ldrsh	r0, [r1, r4]
    cmp	r0, #0
    blt	.L_skip_5
    cmp	r0, r2
    bge	.L_skip_5
    lsl	r0, r0, #1
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_5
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
.L_skip_5:
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
