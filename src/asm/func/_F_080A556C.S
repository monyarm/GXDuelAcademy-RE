.file "_F_080A556C.S"
.thumb
    push	{r4, lr}
    ldr	r0, =VRAM + 0xA000
    ldr	r4, =exam_ui_tiles_table
    ldr	r2, [r4, #4]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xA020
    ldr	r2, [r4, #8]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x1E0
    ldr	r1, =exam_ui_palettes_table
    ldr	r1, [r1, #4]
    movs	r2, #32
    bl	F_080E1CBC
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
