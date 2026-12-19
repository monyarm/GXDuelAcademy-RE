.file "_F_080E76E8.S"
.thumb
F_080E76E8:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =SysState
    movs	r0, #250
    lsl	r0, r0, #1
    add	r7, r5, r0
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #18
    lsr	r6, r0, #24
    cmp	r6, #0
    beq	.L_skip
    ldr	r4, =UnkRam_03001800
    add	r0, r4, #0
    bl	F_080E3ED8
    movs	r0, #186
    lsl	r0, r0, #1
    add	r1, r5, r0
    movs	r6, #0
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r6, [r0, #0]
    ldr	r0, =VRAM + 0x4000
    movs	r1, #128
    lsl	r1, r1, #6
    bl	FastClearMemory
.L_loop:
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #4
    bl	FastClearMemory
    bl	BgResetOffsets
    bl	ClearScreenFade
    bl	F_080E27CC
    add	r0, r4, #0
    bl	F_080E3ED8
    ldr	r1, =REG_BG0CNT
    movs	r0, #5
    strh	r0, [r1, #0]
    movs	r4, #160
    lsl	r4, r4, #19
    ldr	r5, =ui_system_debug_font_pal
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    strh	r6, [r4, #0]
    ldr	r0, =OBJ_VRAM
    ldr	r1, =ui_system_debug_font
    movs	r2, #128
    lsl	r2, r2, #5
    bl	LoadDataInWordChuncks
    ldr	r4, =OBJ_PLTT
    add	r0, r4, #0
    add	r1, r5, #0
.L_loop_2:
    movs	r2, #32
    bl	LoadDataInWordChuncks
    strh	r6, [r4, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    ldr	r4, =UnkRam_0200A200
    add	r0, r4, #0
    movs	r1, #20
    bl	FastClearMemory
    movs	r0, #8
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #1
    strh	r0, [r4, #2]
    strh	r6, [r4, #4]
    ldrh	r2, [r7, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r7, #0]
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
