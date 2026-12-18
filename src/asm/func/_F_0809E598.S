.file "_F_0809E598.S"
.thumb
F_0809E598:
    push	{lr}
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #232
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_3
    ldr	r0, =RoomState
    movs	r2, #162
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, =0x0000FFFF
    ldrh	r2, [r1, #0]
    cmp	r2, r0
    beq	.L_skip_4
    ldrh	r0, [r1, #0]
    bl	F_080E6DAC
.L_skip_4:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
