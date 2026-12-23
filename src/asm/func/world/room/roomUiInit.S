.file "roomUiInit.S"
.thumb
RoomUiInit:
    push	{r4, r5, r6, r7, lr}
    ldr	r7, =RoomState
    movs	r1, #172
    lsl	r1, r1, #1
    add	r0, r7, #0
    bl	CallsFastClearMemory
    ldr	r6, =SysState
    movs	r0, #186
    lsl	r0, r0, #1
    add	r1, r6, r0
    movs	r4, #0
    movs	r0, #1
    strh	r0, [r1, #0]
    movs	r5, #128
    lsl	r5, r5, #19
    strh	r4, [r5, #0]
    bl	ResetBgAffine
    bl	BgResetOffsets
    ldr	r0, =REG_BLDCNT
    ldr	r2, =0x00003F3F
    add	r1, r2, #0
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r4, [r0, #0]
    sub	r0, #12
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    ldr	r1, =REG_WIN0H
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #160
    strh	r0, [r1, #0]
    ldrh	r1, [r5, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r5, #0]
    bl	FadeScreenToBlack
    bl	SetUpRoomBackgrounds
    bl	F_0809C840
    bl	F_0809BF5C
    bl	F_0809BF84
    str	r4, [r7, #0]
    movs	r1, #168
    lsl	r1, r1, #1
    add	r0, r7, r1
    str	r4, [r0, #0]
    strh	r4, [r7, #4]
    strh	r4, [r7, #6]
    strh	r4, [r7, #16]
    ldr	r2, =SysState_unk_212
    add	r6, r6, r2
    ldrh	r0, [r6, #0]
    bl	GetEventScript
    str	r0, [r7, #12]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r2, r7, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    sub	r1, #2
    and	r0, r1
    sub	r1, #12
    and	r0, r1
    sub	r1, #16
    and	r0, r1
    sub	r1, #32
    and	r0, r1
    movs	r1, #127
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =UnkRam_03002EC0
    movs	r1, #44
    bl	CallsFastClearMemory
    movs	r2, #162
    lsl	r2, r2, #1
    add	r1, r7, r2
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #0]
    movs	r0, #1
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
