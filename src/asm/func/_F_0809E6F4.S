.file "_F_0809E6F4.S"
.thumb
F_0809E6F4:
    push	{r4, lr}
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r4, #0
.L_loop_4:
    add	r0, r4, #0
    bl	F_080BD6C8
    add	r4, #1
    cmp	r4, #2
    bls	.L_loop_4
    bl	F_0809C030
    bl	F_080A1814
    bl	F_080A80C0
    ldr	r4, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r4, r1
    movs	r1, #0
    str	r1, [r0, #0]
    ldr	r0, =RoomState
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_14
    ldr	r2, =SysState_unk_222_0
    add	r1, r4, r2
    movs	r0, #6
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_15
    bl	F_080E67A4
    ldr	r2, =SysState_unk_21E
    add	r1, r4, r2
    strh	r0, [r1, #0]
.L_skip_15:
    ldr	r0, =SaveData
    ldr	r1, =SaveData_room
    add	r0, r0, r1
    ldr	r1, =~SaveData_room_MASK
    ldrh	r2, [r0, #0]
    and	r1, r2
    strh	r1, [r0, #0]
    ldr	r0, =F_080CCEAC+1
.L_skip_14:
    bl	F_080E17E0
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
