.file "_F_080A4C30.S"
.thumb
F_080A4C30:
.L_loop:
    push	{r4, lr}
    ldr	r1, =REG_BG0CNT
    ldr	r2, =0x00000E02
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00001E09
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00000F84
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00001F0F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #192
    lsl	r1, r1, #9
    bl	CallsFastClearMemory
    ldr	r0, =OBJ_PLTT + 0x1E0
    ldr	r4, =ui_system_debug_font_pal
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r0, #160
    lsl	r0, r0, #19
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
