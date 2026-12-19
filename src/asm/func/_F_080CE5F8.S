.file "_F_080CE5F8.S"
.thumb
F_080CE5F8:
    push	{r4, lr}
    ldr	r4, =SaveData
    movs	r0, #83
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip
    ldr	r0, =SaveData_room
    add	r2, r4, r0
    ldr	r0, =~SaveData_room_MASK
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #6
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =SysState
    ldr	r1, =SysState_unk_212
    add	r0, r0, r1
    movs	r1, #253
    lsl	r1, r1, #2
    strh	r1, [r0, #0]
    ldr	r1, =UnkRam_03001800
    ldr	r0, =F_0809FCA0+1
    str	r0, [r1, #0]
.L_skip:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
