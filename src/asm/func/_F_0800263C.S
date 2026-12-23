.file "_F_0800263C.S"
.thumb
F_0800263C:
    push	{r4, lr}
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #33
    strh	r1, [r0, #0]
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #64
    strh	r0, [r1, #0]
    ldr	r0, =VRAM + 0x4000
    movs	r1, #128
    lsl	r1, r1, #6
    bl	FastClearMemory
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #160
    lsl	r1, r1, #6
    bl	FastClearMemory
    ldr	r4, =UnkRam_0200A240
    ldr	r0, [r4, #36]
    bl	F_080E3ED8
.L_loop:
    ldr	r0, [r4, #40]
    bl	SetTextCanvas
    ldr	r1, =REG_BG0CNT
    movs	r0, #134
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00004104
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00000407
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00000305
    add	r0, r2, #0
    strh	r0, [r1, #0]
    bl	BgResetOffsets
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r4, =ui_system_debug_font_pal
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
