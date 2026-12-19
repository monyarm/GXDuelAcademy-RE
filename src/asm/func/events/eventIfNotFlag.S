.file "eventIfNotFlag.S"
.thumb
EventIfNotFlag:
    push	{r4, lr}
    ldrh	r1, [r0, #0]
    ldrh	r4, [r0, #2]
    add	r0, r1, #0
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_8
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
.L_skip_8:
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
