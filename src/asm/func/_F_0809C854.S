.file "_F_0809C854.S"
.thumb
F_0809C854:
    push	{r4, r5, r6, lr}
    mov	r6, sl
    mov	r5, r9
    mov	r4, r8
    push	{r4, r5, r6}
    mov	r9, r0
    mov	sl, r1
    ldr	r0, =location_bg_tiles_table
    mov	r2, r9
    lsl	r1, r2, #2
    add	r0, r1, r0
    ldr	r5, [r0, #0]
    ldr	r0, =location_bg_map_table
    add	r0, r1, r0
    ldr	r6, [r0, #0]
    ldr	r0, =location_bg_palette_table
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    mov	r8, r1
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #32
    bl	CallsFastClearMemory
    ldr	r0, =VRAM + 0x20
    mov	r1, sl
    lsl	r4, r1, #2
    add	r5, r4, r5
    ldr	r2, [r5, #0]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xF800
    add	r6, r4, r6
    ldr	r2, [r6, #0]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    movs	r0, #160
    lsl	r0, r0, #19
    add	r4, r8
    ldr	r1, [r4, #0]
    movs	r2, #128
    lsl	r2, r2, #1
    bl	F_080E1CBC
    ldr	r0, =UnkRam_03002EB8
    mov	r2, r9
    strh	r2, [r0, #4]
    mov	r1, sl
    strh	r1, [r0, #6]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
