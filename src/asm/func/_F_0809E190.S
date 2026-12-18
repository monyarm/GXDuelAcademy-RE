.file "_F_0809E190.S"
.thumb
F_0809E190:
    push	{lr}
    ldr	r1, =sound_sfx_index
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r3, [r0, #0]
    ldr	r0, =RoomState
    movs	r1, #170
    lsl	r1, r1, #1
    add	r2, r0, r1
    ldrb	r1, [r2, #0]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #65
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #64
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r0, r3, #0
    bl	F_080E6D88
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
