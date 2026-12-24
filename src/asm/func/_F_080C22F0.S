.file "_F_080C22F0.S"
.thumb
F_080C22F0:
    push	{r4, r5, r6, lr}
    movs	r4, #0
    movs	r5, #128
    lsl	r5, r5, #11
.L_loop:
    lsr	r0, r5, #16
    lsl	r0, r0, #6
    ldr	r1, =VRAM + 0x804
    add	r0, r0, r1
    movs	r1, #22
    bl	FastClearMemory
    movs	r2, #128
    lsl	r2, r2, #9
    add	r5, r5, r2
    add	r4, #1
    cmp	r4, #8
    ble	.L_loop
    ldr	r0, =VRAM + 0x7CC0
    ldr	r1, =ui_pda_progress_bar_pal
    ldr	r6, =0x00001111
    add	r3, r6, #0
    add	r2, r0, #0
    add	r2, #30
.L_loop_2:
    strh	r3, [r2, #0]
    sub	r2, #2
    cmp	r2, r0
    bge	.L_loop_2
    movs	r4, #0
    ldr	r0, =0x0000C1E6
    add	r5, r0, #0
    movs	r2, #192
    lsl	r2, r2, #10
    movs	r3, #128
    lsl	r3, r3, #9
.L_loop_3:
    lsr	r0, r2, #16
    lsl	r0, r0, #1
    ldr	r6, =VRAM + 0xB80
    add	r0, r0, r6
    strh	r5, [r0, #0]
    add	r2, r2, r3
    add	r4, #1
    cmp	r4, #8
    ble	.L_loop_3
    ldr	r0, =OBJ_PLTT + 0x120
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x63E0
    ldr	r1, =ui_pda_progress_bar
    movs	r2, #8
    movs	r3, #1
    bl	LoadTiles2D
    movs	r0, #0
    bl	F_08001958
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    bl	UpdateLayers
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
