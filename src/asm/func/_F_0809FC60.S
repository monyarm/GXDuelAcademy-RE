.file "_F_0809FC60.S"
.thumb
F_0809FC60:
    push	{lr}
    bl	F_080E67A4
    ldr	r1, =SysState
    ldr	r2, =SysState_unk_21E
    add	r1, r1, r2
    strh	r0, [r1, #0]
    ldr	r1, =SaveData
    ldr	r0, =SaveData_room
    add	r1, r1, r0
    ldr	r0, =~SaveData_room_MASK
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =F_080CCEAC+1
    bl	F_080E17E0
    movs	r0, #0
    pop	{r1}
    bx	r1
    .ltorg
