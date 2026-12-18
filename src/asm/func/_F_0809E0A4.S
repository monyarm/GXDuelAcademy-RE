.file "_F_0809E0A4.S"
.thumb
F_0809E0A4:
    push	{lr}
    ldr	r1, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	F_0809C8F8
    bl	F_0809CCD4
.L_skip:
    bl	F_080A17E4
    bl	F_0809BFB8
    bl	F_080A7E04
    pop	{r0}
    bx	r0
    .ltorg
