.file "_F_080EBDC4.S"
.thumb
F_080EBDC4:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =OBJ_VRAM + 0x7280
    ldr	r1, =island_map_sprites_b
    ldr	r1, [r1, #0]
    movs	r2, #4
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0x1E0
    ldr	r1, =island_map_sprites_b + 4
    ldr	r1, [r1, #0]
    movs	r2, #32
    bl	CopyData
    movs	r5, #229
    lsl	r5, r5, #2
    movs	r0, #0
    movs	r1, #0
    add	r2, r5, #0
    bl	AllocateSprite
    ldr	r4, =UnkRam_03002F70
    str	r0, [r4, #0]
    movs	r0, #0
    movs	r1, #0
    add	r2, r5, #0
    bl	AllocateSprite
    str	r0, [r4, #4]
    add	r5, #2
    movs	r0, #0
    movs	r1, #0
    add	r2, r5, #0
    bl	AllocateSprite
    str	r0, [r4, #8]
    movs	r0, #0
    movs	r1, #0
    add	r2, r5, #0
    bl	AllocateSprite
    str	r0, [r4, #12]
    ldr	r1, [r4, #4]
    movs	r0, #32
    ldrh	r2, [r1, #12]
    orr	r0, r2
    strh	r0, [r1, #12]
    ldr	r1, [r4, #12]
    movs	r0, #16
    ldrh	r2, [r1, #12]
    orr	r0, r2
    strh	r0, [r1, #12]
    movs	r5, #0
    ldr	r0, =table_17D7178
    ldrh	r7, [r0, #10]
    movs	r6, #8
    add	r3, r4, #0
.L_loop:
    ldr	r1, [r3, #0]
    movs	r0, #31
    ldrh	r2, [r1, #20]
    and	r0, r2
    strh	r0, [r1, #20]
    ldr	r2, [r3, #0]
    movs	r0, #96
    ldrh	r1, [r2, #20]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strh	r0, [r2, #20]
    ldr	r1, [r3, #0]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r0, r2, #0
    ldrh	r2, [r1, #12]
    orr	r0, r2
    strh	r0, [r1, #12]
    ldr	r0, [r3, #0]
    strh	r7, [r0, #10]
    ldr	r1, [r3, #0]
    movs	r0, #240
    ldrb	r2, [r1, #9]
    orr	r0, r2
    strb	r0, [r1, #9]
    ldr	r0, [r3, #0]
    strh	r6, [r0, #4]
    ldmia	r3!, {r0}
    strh	r6, [r0, #6]
    add	r5, #1
    cmp	r5, #3
    bls	.L_loop
    movs	r0, #0
    strh	r0, [r4, #16]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
