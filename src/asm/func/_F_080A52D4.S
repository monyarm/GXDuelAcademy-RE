.file "_F_080A52D4.S"
.thumb
    push	{r4, r5, lr}
    ldr	r0, =0x06008020
    ldr	r5, =exam_ui_tiles_table
    ldr	r2, [r5, #0]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0600F000
    ldr	r4, =exam_ui_maps_table
    ldr	r2, [r4, #0]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    ldr	r0, =0x050001A0
    ldr	r1, =exam_ui_palettes_table
    ldr	r1, [r1, #0]
    movs	r2, #64
    bl	F_080E1CBC
    ldr	r0, =0x0600C020
    ldr	r2, [r5, #36]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0600F800
    ldr	r2, [r4, #36]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
