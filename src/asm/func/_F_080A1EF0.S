.file "_F_080A1EF0.S"
.thumb
F_080A1EF0:
    push	{r4, lr}
    bl	F_0809E280
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #1
    bne	.L_skip
    movs	r1, #0
    ldr	r2, =RoomState
    movs	r3, #0
    add	r0, r2, #0
    add	r0, #20
.L_loop:
    strh	r3, [r0, #0]
    add	r0, #2
    add	r1, #1
    cmp	r1, #7
    bls	.L_loop
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
