.file "eventIfRankAbove.S"
.thumb
EventIfRankAbove:
    push	{lr}
    ldrh	r2, [r0, #2]
    ldr	r1, =BaseMemoryAddr
    ldr	r3, =0x00004CE8
    add	r1, r1, r3
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #28
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bls	.L_skip_2
    add	r0, r2, #0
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
.L_skip_2:
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
