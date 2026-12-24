.file "_F_080EB7C4.S"
.thumb
F_080EB7C4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r0, #0
    mov	r9, r0
    movs	r7, #0
    movs	r1, #1
    neg	r1, r1
    mov	r8, r1
    ldr	r0, =OBJ_VRAM + 0x6280
    ldr	r4, =island_map_cursor_tiles
    ldr	r1, [r4, #0]
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x62C0
    ldr	r1, [r4, #4]
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0x1C0
    ldr	r5, =island_map_cursor_palettes
    ldr	r1, [r5, #0]
    movs	r2, #32
    bl	CopyData
    ldr	r0, =OBJ_VRAM + 0x6200
    ldr	r1, [r4, #8]
    movs	r2, #1
    movs	r3, #6
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x6220
    ldr	r1, [r4, #12]
    movs	r2, #1
    movs	r3, #6
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0x1E0
    ldr	r1, [r5, #8]
    movs	r2, #32
    bl	CopyData
    ldr	r0, =MapCursor
    str	r7, [r0, #4]
    str	r7, [r0, #8]
    ldr	r0, =SysState
    movs	r2, #136
    lsl	r2, r2, #2
    add	r1, r0, r2
    ldr	r0, =0x0000FFFF
    ldrh	r3, [r1, #0]
    cmp	r3, r0
    bne	.L_skip
    ldr	r0, =SaveData
    ldr	r6, =SaveData_player + SavePlayer_dorm
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r1, r0, #30
    cmp	r1, #1
    beq	.L_skip_2
    cmp	r1, #1
    bgt	.L_skip_3
    cmp	r1, #0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r1, #2
    beq	.L_skip_6
    b	.L_skip_5
.L_skip_4:
    ldr	r1, =MapScreen
    movs	r0, #1
    ldrh	r1, [r1, #16]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #0
    mov	r8, r0
    b	.L_skip_5
    .ltorg
.L_skip_2:
    ldr	r0, =MapScreen
    ldrh	r0, [r0, #18]
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_5
    movs	r1, #1
    mov	r8, r1
    b	.L_skip_5
    .ltorg
.L_skip_6:
    ldr	r1, =MapScreen
    movs	r0, #1
    ldrh	r1, [r1, #20]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    movs	r2, #2
    b	.L_skip_7
    .ltorg
.L_skip:
    ldr	r0, =MapScreen
    ldrh	r2, [r1, #0]
    lsl	r1, r2, #1
    add	r0, #16
    add	r1, r1, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
.L_skip_7:
    mov	r8, r2
.L_skip_5:
    movs	r0, #1
    neg	r0, r0
    cmp	r8, r0
    beq	.L_skip_8
    ldr	r2, =MapCursor
    ldr	r1, =table_17D7A7C
    mov	r3, r8
    lsl	r0, r3, #4
    add	r0, r0, r1
    ldrh	r6, [r0, #0]
    lsl	r1, r6, #4
    str	r1, [r2, #4]
    ldrh	r0, [r0, #2]
    lsl	r0, r0, #4
    str	r0, [r2, #8]
    ldr	r0, =SysState
    movs	r1, #136
    lsl	r1, r1, #2
    add	r0, r0, r1
    strh	r3, [r0, #0]
    b	.L_skip_9
    .ltorg
.L_skip_8:
    movs	r4, #0
    movs	r5, #0
    ldr	r0, =MapScreen
    ldr	r1, =table_17D7A7C
    add	r2, r0, #0
    add	r2, #16
    movs	r3, #1
.L_loop:
    add	r0, r3, #0
    ldrh	r6, [r2, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_10
    ldrh	r0, [r1, #0]
    add	r9, r0
    ldrh	r6, [r1, #2]
    add	r7, r6, r7
    add	r4, #1
.L_skip_10:
    add	r1, #16
    add	r2, #2
    add	r5, #1
    cmp	r5, #7
    bls	.L_loop
    cmp	r4, #0
    beq	.L_skip_11
    mov	r0, r9
    add	r1, r4, #0
    bl	Div
    mov	r9, r0
    add	r0, r7, #0
    add	r1, r4, #0
    bl	Div
    add	r7, r0, #0
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r0, #128
    lsl	r0, r0, #1
    mov	r9, r0
    movs	r7, #128
.L_skip_12:
    movs	r4, #160
    lsl	r4, r4, #11
    movs	r5, #0
    ldr	r1, =MapCursor
    mov	ip, r1
    ldr	r0, =MapScreen
    ldr	r3, =table_17D7A7C
    add	r6, r0, #0
    add	r6, #16
    movs	r2, #1
    mov	sl, r2
.L_loop_2:
    mov	r0, sl
    ldrh	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    ldrh	r2, [r3, #0]
    mov	r1, r9
    sub	r0, r2, r1
    ldrh	r2, [r3, #2]
    sub	r1, r2, r7
    add	r2, r0, #0
    mul	r2, r0
    add	r0, r1, #0
    mul	r0, r1
    add	r2, r2, r0
    cmp	r2, r4
    bcs	.L_skip_13
    add	r4, r2, #0
    mov	r8, r5
.L_skip_13:
    add	r3, #16
    add	r6, #2
    add	r5, #1
    cmp	r5, #7
    bls	.L_loop_2
    movs	r0, #1
    neg	r0, r0
    cmp	r8, r0
    bne	.L_skip_14
    movs	r0, #128
    lsl	r0, r0, #5
    mov	r3, ip
    str	r0, [r3, #4]
    movs	r0, #128
    lsl	r0, r0, #4
    str	r0, [r3, #8]
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r1, =table_17D7A7C
    mov	r6, r8
    lsl	r0, r6, #4
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    lsl	r1, r2, #4
    mov	r3, ip
    str	r1, [r3, #4]
    ldrh	r0, [r0, #2]
    lsl	r0, r0, #4
    str	r0, [r3, #8]
    ldr	r0, =SysState
    movs	r6, #136
    lsl	r6, r6, #2
    add	r0, r0, r6
    mov	r1, r8
    strh	r1, [r0, #0]
.L_skip_9:
    movs	r5, #0
    ldr	r0, =MapCursor
    ldr	r3, =0x0000FFFF
    add	r2, r3, #0
    add	r1, r0, #0
    add	r1, #32
.L_loop_3:
    ldrh	r0, [r1, #0]
    orr	r0, r2
    strh	r0, [r1, #0]
    add	r1, #2
    add	r5, #1
    cmp	r5, #3
    bls	.L_loop_3
    ldr	r4, =MapCursor
    movs	r0, #0
    strh	r0, [r4, #46]
    strh	r0, [r4, #48]
    mov	r6, r8
    strh	r6, [r4, #40]
    ldr	r1, =0x0000FFFF
    add	r0, r1, #0
    ldrh	r1, [r4, #42]
    orr	r1, r0
    strh	r1, [r4, #42]
    ldrh	r2, [r4, #44]
    orr	r0, r2
    strh	r0, [r4, #44]
    bl	FindNextMapAreas
    ldr	r2, =MapScreen
    ldr	r0, [r4, #4]
    ldr	r1, [r2, #0]
    sub	r0, r0, r1
    ldr	r1, [r4, #8]
    ldr	r2, [r2, #4]
    sub	r1, r1, r2
    lsl	r0, r0, #12
    asr	r0, r0, #16
    lsl	r1, r1, #12
    asr	r1, r1, #16
    movs	r2, #197
    lsl	r2, r2, #2
    bl	AllocateSprite
    str	r0, [r4, #0]
    movs	r1, #31
    ldrh	r3, [r0, #20]
    and	r1, r3
    strh	r1, [r0, #20]
    ldr	r2, [r4, #0]
    movs	r0, #96
    ldrh	r6, [r2, #20]
    and	r0, r6
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r2, #20]
    ldr	r1, [r4, #0]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r0, r2, #0
    ldrh	r3, [r1, #12]
    orr	r0, r3
    strh	r0, [r1, #12]
    ldr	r2, [r4, #0]
    movs	r0, #15
    ldrb	r6, [r2, #9]
    and	r0, r6
    movs	r1, #224
    orr	r0, r1
    strb	r0, [r2, #9]
    ldr	r1, [r4, #0]
    ldr	r6, =table_17D7178
    ldrh	r0, [r6, #10]
    strh	r0, [r1, #10]
    ldr	r0, [r4, #0]
    movs	r1, #8
    strh	r1, [r0, #4]
    ldr	r0, [r4, #0]
    strh	r1, [r0, #6]
    ldr	r5, =0x00000311
    movs	r0, #0
    movs	r1, #0
    add	r2, r5, #0
    bl	AllocateSprite
    str	r0, [r4, #12]
    movs	r0, #0
    movs	r1, #0
    add	r2, r5, #0
    bl	AllocateSprite
    str	r0, [r4, #16]
    sub	r5, #1
    movs	r0, #0
    movs	r1, #0
    add	r2, r5, #0
    bl	AllocateSprite
    str	r0, [r4, #20]
    movs	r0, #0
    movs	r1, #0
    add	r2, r5, #0
    bl	AllocateSprite
    str	r0, [r4, #24]
    ldr	r1, [r4, #16]
    movs	r0, #32
    ldrh	r2, [r1, #12]
    orr	r0, r2
    strh	r0, [r1, #12]
    ldr	r1, [r4, #24]
    movs	r0, #16
    ldrh	r3, [r1, #12]
    orr	r0, r3
    strh	r0, [r1, #12]
    movs	r5, #0
    movs	r7, #0
    ldrh	r6, [r6, #0]
    mov	ip, r4
    mov	r3, ip
    add	r3, #12
    movs	r4, #4
.L_loop_4:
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
    ldr	r1, [r3, #0]
    movs	r0, #240
    ldrb	r2, [r1, #9]
    orr	r0, r2
    strb	r0, [r1, #9]
    ldr	r0, [r3, #0]
    strh	r6, [r0, #10]
    ldr	r0, [r3, #0]
    strh	r4, [r0, #4]
    ldmia	r3!, {r0}
    strh	r4, [r0, #6]
    add	r5, #1
    cmp	r5, #3
    bls	.L_loop_4
    movs	r0, #0
    mov	r3, ip
    strh	r0, [r3, #28]
    strh	r0, [r3, #30]
    bl	FindNextMapAreas
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
