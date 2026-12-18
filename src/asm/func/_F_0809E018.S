.file "_F_0809E018.S"
.thumb
F_0809E018:
    push	{r4, lr}
    bl	F_08001F60
    ldr	r4, =RoomState
    movs	r1, #168
    lsl	r1, r1, #1
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    bl	CallFunctionBxR0
.L_skip:
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #16
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r1, =REG_BG0HOFS
    ldrh	r0, [r4, #4]
    strh	r0, [r1, #0]
    ldr	r2, =REG_BG0VOFS
    ldrh	r1, [r4, #6]
    strh	r1, [r2, #0]
    ldr	r3, =REG_BG2HOFS
    ldr	r2, =UnkRam_030030D0
    ldrh	r4, [r2, #0]
    add	r0, r0, r4
    strh	r0, [r3, #0]
    ldr	r0, =REG_BG2VOFS
    ldrh	r2, [r2, #2]
    add	r1, r1, r2
    strh	r1, [r0, #0]
    ldr	r1, =REG_BG3HOFS
    ldr	r2, =UnkRam_03002EB8
    ldrh	r0, [r2, #0]
    strh	r0, [r1, #0]
    add	r1, #2
    ldrh	r0, [r2, #2]
    strh	r0, [r1, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
