.file "eventBackground.S"
.thumb
EventBackground:
    push	{lr}
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #8
    movs	r1, #255
    and	r1, r0
    cmp	r2, #26
    bne	.L_skip_2
    ldr	r0, =BaseMemoryAddr
    ldr	r2, =0x0000384C
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r2, r0, #20
.L_skip_2:
    cmp	r1, #3
    bne	.L_skip_3
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =UnkRam_0200384D - BaseMemoryAddr
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r1, r0, #30
.L_skip_3:
    add	r0, r2, #0
    bl	F_0809C854
    ldr	r1, =RoomState
    movs	r2, #170
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #9
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
