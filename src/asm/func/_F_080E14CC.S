.file "_F_080E14CC.S"
.thumb
F_080E14CC:
    push	{r4, lr}
    ldr	r4, =SaveData
    ldr	r1, =0x00006188
    add	r0, r4, #0
    bl	FastClearMemory
    bl	SetRomLanguage
    movs	r0, #25
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    movs	r1, #33
    neg	r1, r1
    and	r0, r1
    sub	r1, #32
    and	r0, r1
    movs	r1, #128
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #1
    ldrb	r1, [r4, #1]
    orr	r0, r1
    strb	r0, [r4, #1]
    movs	r0, #0
    bl	SetDP
    ldr	r0, =SaveData_dorm
    add	r2, r4, r0
    movs	r0, #61
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #48
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	F_080E15CC
    ldr	r0, =WeekDay - SaveData
    add	r1, r4, r0
    movs	r0, #0
    str	r0, [r1, #0]
    ldr	r1, =SaveData_room
    add	r2, r4, r1
    ldr	r0, =~SaveData_room_MASK
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #26
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =UnkRam_0200384D - SaveData
    add	r4, r4, r0
    movs	r0, #49
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    bl	JustReturns3
    bl	F_080CCF34
    bl	UpdateHeadChecksum
    bl	WriteSaveData
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
