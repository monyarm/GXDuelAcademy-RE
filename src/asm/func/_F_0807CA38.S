.file "_F_0807CA38.S"
.thumb
F_0807CA38:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    ldr	r0, =UnkRam_02028234
    movs	r1, #4
    bl	FastClearMemory
    ldr	r0, =VRAM + 0x800
    movs	r1, #128
    lsl	r1, r1, #5
    bl	FastClearMemory
    ldr	r0, =VRAM + 0x5A00
    ldr	r1, =ui_duel_field_zones_b
    ldr	r2, =0x00003D60
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0x4040
    ldr	r1, =duel_field_designs
    ldr	r4, =DuelFieldState
    ldrh	r3, [r4, #8]
    lsl	r2, r3, #2
    add	r2, r2, r1
    ldrb	r3, [r4, #3]
    lsl	r1, r3, #29
    lsr	r1, r1, #30
    ldr	r2, [r2, #0]
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    movs	r2, #159
    lsl	r2, r2, #5
    bl	LoadDataInWordChuncks
    ldr	r2, =VRAM + 0x1000
    ldr	r1, =duel_field_maps
    ldrb	r4, [r4, #3]
    lsl	r0, r4, #29
    lsr	r0, r0, #30
    lsl	r0, r0, #2
    add	r0, r0, r1
.L_loop_3:
    ldr	r4, [r0, #0]
    movs	r0, #0
    ldr	r1, =sprites_field_card_back_b
    mov	ip, r1
    ldr	r7, =0x000003FF
.L_loop_2:
    add	r6, r2, #0
    add	r6, #64
    add	r1, r0, #1
    add	r3, r2, #0
    movs	r5, #29
.L_loop:
    ldrh	r2, [r4, #0]
    add	r0, r7, #0
.L_loop_4:
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    add	r0, r2, #1
    strh	r0, [r3, #0]
.L_skip:
    add	r4, #2
    add	r3, #2
    sub	r5, #1
.L_loop_5:
    cmp	r5, #0
    bge	.L_loop
    add	r2, r6, #0
    add	r0, r1, #0
    cmp	r0, #19
    ble	.L_loop_2
    ldr	r0, =OBJ_VRAM + 0x680
    mov	r1, ip
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0xE80
    ldr	r1, =sprites_field_marker
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x6C0
    ldr	r1, =sprites_field_card_dark
    movs	r2, #3
    movs	r3, #4
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x720
    ldr	r1, =sprites_field_card_light
    movs	r2, #3
    movs	r3, #4
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x1800
    ldr	r4, =sprites_field_hands
    movs	r5, #16
    str	r5, [sp, #0]
    add	r1, r4, #0
    movs	r2, #8
    movs	r3, #4
    bl	F_080E3DA8
    ldr	r0, =OBJ_VRAM + 0x1900
    movs	r3, #192
    lsl	r3, r3, #7
    add	r4, r4, r3
    str	r5, [sp, #0]
    add	r1, r4, #0
    movs	r2, #2
    movs	r3, #4
    bl	F_080E3DA8
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
