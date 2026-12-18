.file "_F_08097100.S"
.thumb
F_08097100:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    ldr	r5, =DuelFieldState
    ldrh	r4, [r5, #4]
    movs	r0, #2
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #4
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_3
    bl	F_08096E18
    movs	r0, #4
    ldrh	r1, [r5, #4]
    orr	r0, r1
    strh	r0, [r5, #4]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #2
    orr	r0, r4
    ldr	r1, =0x0000FFFB
    and	r0, r1
    strh	r0, [r5, #4]
    ldr	r1, =DuelState
    movs	r0, #1
    ldrb	r1, [r1, #24]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #1
    ldrb	r2, [r5, #24]
    orr	r0, r2
    strb	r0, [r5, #24]
.L_skip_4:
    cmp	r6, #255
    bne	.L_skip_5
    b	.L_return
.L_skip_5:
    movs	r5, #127
    and	r5, r6
    add	r0, r5, #0
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_6
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PlayerDuelData
    lsl	r4, r5, #2
    add	r4, r4, r5
    lsl	r4, r4, #4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r4, r4, r1
    add	r4, r4, r2
    ldrh	r2, [r4, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #17
    bl	F_08096FB0
    ldr	r0, =OBJ_VRAM + 0x180
    add	r4, #48
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #20
    sub	r1, #128
    ldr	r2, =dragon_icon
    add	r1, r1, r2
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =OBJ_PLTT + 0x100
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #22
    sub	r1, #32
    ldr	r2, =icon_palettes
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x980
    ldrb	r2, [r4, #0]
    lsr	r1, r2, #5
    sub	r1, #1
    lsl	r1, r1, #7
    ldr	r2, =icon_attribute_large_light
    add	r1, r1, r2
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =OBJ_PLTT + 0x120
    ldrb	r4, [r4, #0]
    lsr	r1, r4, #5
    sub	r1, #1
    lsl	r1, r1, #5
    ldr	r2, =icon_attribute_large_light_pal
    add	r1, r1, r2
    b	.L_skip_7
    .ltorg
.L_skip_6:
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r3, =PlayerDuelData
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r0
    add	r1, r1, r2
    add	r4, r1, r3
    ldrh	r2, [r4, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #17
    bl	F_08096E58
    add	r5, r4, #0
    add	r5, #48
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #27
    cmp	r0, #20
    bhi	.L_skip_9
    ldr	r0, =OBJ_VRAM + 0x180
    lsr	r1, r1, #20
    sub	r1, #128
    ldr	r2, =dragon_icon
    add	r1, r1, r2
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =OBJ_PLTT + 0x100
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #22
    sub	r1, #32
    ldr	r2, =icon_palettes
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x980
    ldrb	r2, [r5, #0]
    lsr	r1, r2, #5
    sub	r1, #1
    lsl	r1, r1, #7
.L_skip_8:
    ldr	r2, =icon_attribute_large_light
    add	r1, r1, r2
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =OBJ_PLTT + 0x120
    ldrb	r5, [r5, #0]
    lsr	r1, r5, #5
    sub	r1, #1
    lsl	r1, r1, #5
    ldr	r2, =icon_attribute_large_light_pal
    add	r1, r1, r2
    b	.L_skip_7
    .ltorg
.L_skip_9:
    bl	F_08096E18
    ldr	r2, =card_stats
    ldrh	r4, [r4, #36]
    lsl	r1, r4, #17
    lsr	r0, r1, #15
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r3, #248
    lsl	r3, r3, #17
    and	r0, r3
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_11
    lsr	r0, r1, #15
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    and	r0, r3
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_12
    lsr	r0, r1, #15
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    sub	r0, #2
    lsl	r0, r0, #7
    ldr	r1, =icon_attribute_large_light
    add	r1, r0, r1
    b	.L_skip_13
    .ltorg
.L_skip_12:
    ldr	r1, =icon_attribute_large_trap
    b	.L_skip_13
    .ltorg
.L_skip_11:
    ldr	r1, =icon_attribute_large_spell
.L_skip_13:
    ldr	r0, =OBJ_VRAM + 0x980
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3D74
    ldr	r4, =card_stats
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
.L_skip_10:
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r0, r1, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r2, #248
    lsl	r2, r2, #17
    and	r0, r2
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_14
    lsr	r0, r1, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    and	r0, r2
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_15
    lsr	r0, r1, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    sub	r0, #2
    lsl	r0, r0, #5
    ldr	r1, =icon_attribute_large_light_pal
    add	r1, r0, r1
    b	.L_skip_16
    .ltorg
.L_skip_15:
    ldr	r1, =icon_attribute_large_trap_pal
    b	.L_skip_16
    .ltorg
.L_skip_14:
    ldr	r1, =icon_attribute_large_spell_pal
.L_skip_16:
    ldr	r0, =OBJ_PLTT + 0x120
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r4, =card_stats
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r0, r1, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r2, #224
    lsl	r2, r2, #12
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_17
    b	.L_return
.L_skip_17:
    ldr	r0, =OBJ_VRAM + 0x180
    lsr	r1, r1, #15
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    and	r1, r2
    lsr	r1, r1, #10
    sub	r1, #128
    ldr	r2, =icon_spell_trap_counter
    add	r1, r1, r2
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =OBJ_PLTT + 0x100
    ldr	r1, =icon_spell_trap_pal
.L_skip_7:
    movs	r2, #32
    bl	LoadDataInWordChuncks
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #20
    bhi	.L_skip_18
    movs	r0, #8
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_19
    add	r0, r6, #0
    bl	F_08096A5C
.L_skip_19:
    ldr	r0, =0x00900098
    ldr	r2, =0x0000800C
    movs	r1, #64
    bl	F_080E2DF4
    ldr	r0, =0x009000A8
    ldr	r2, =0x0000904C
    movs	r1, #64
    bl	F_080E2DF4
    movs	r4, #0
.L_loop:
    lsl	r0, r4, #5
    movs	r1, #145
    lsl	r1, r1, #16
    orr	r0, r1
    lsl	r2, r4, #18
    movs	r1, #160
    lsl	r1, r1, #17
    add	r2, r2, r1
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	F_080E2DF4
    add	r4, #1
    cmp	r4, #3
    ble	.L_loop
    ldr	r0, =0x00910080
    movs	r2, #168
    lsl	r2, r2, #1
    movs	r1, #64
    bl	F_080E2DF4
    ldr	r0, =0x00910090
    movs	r1, #128
    lsl	r1, r1, #8
    movs	r2, #169
    lsl	r2, r2, #1
    bl	F_080E2DF4
    b	.L_return
    .ltorg
.L_skip_18:
    ldr	r0, =0x009000E0
    ldr	r2, =0x0000904C
    movs	r1, #64
    bl	F_080E2DF4
    movs	r4, #0
.L_loop_2:
    lsl	r0, r4, #5
    movs	r1, #145
    lsl	r1, r1, #16
    orr	r0, r1
    lsl	r2, r4, #18
    movs	r1, #160
    lsl	r1, r1, #17
    add	r2, r2, r1
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	F_080E2DF4
    add	r4, #1
    cmp	r4, #5
    ble	.L_loop_2
    ldr	r4, =card_stats
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_20
    ldr	r0, =0x009000D0
    ldr	r2, =0x0000800C
    movs	r1, #64
    bl	F_080E2DF4
    ldr	r0, =0x009100C0
    movs	r2, #172
    lsl	r2, r2, #1
    movs	r1, #64
    bl	F_080E2DF4
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r0, =0x009100C0
    movs	r1, #129
    lsl	r1, r1, #7
    movs	r2, #172
    lsl	r2, r2, #1
    bl	F_080E2DF4
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
