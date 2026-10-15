.file "_F_080C1F7C.S"
.thumb
    push	{r4, r5, r6, lr}
    mov	r6, r8
    push	{r6}
    add	r4, r1, #0
    ldr	r1, =location_bg_tiles_table
    lsl	r0, r0, #2
    add	r1, r0, r1
    ldr	r5, [r1, #0]
    ldr	r1, =location_bg_map_table
    add	r1, r0, r1
    ldr	r6, [r1, #0]
    ldr	r1, =location_bg_palette_table
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r8, r0
    ldr	r0, =VRAM + 0x8000
    movs	r1, #32
    bl	FastClearMemory
    ldr	r0, =VRAM + 0x8020
    lsl	r4, r4, #2
    add	r5, r4, r5
    ldr	r2, [r5, #0]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    ldr	r1, =REG_BG3CNT
    movs	r0, #11
    strh	r0, [r1, #0]
    movs	r0, #192
    lsl	r0, r0, #19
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
    ldr	r1, =REG_BG3VOFS
    movs	r0, #40
    strh	r0, [r1, #0]
    sub	r1, #2
    movs	r0, #60
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
