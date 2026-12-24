.file "_F_0808C2F8.S"
.thumb
F_0808C2F8:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    movs	r0, #226
    lsl	r0, r0, #2
    ldr	r4, =ScreenWork
    ldrh	r2, [r4, #8]
    lsl	r1, r2, #20
    lsr	r1, r1, #20
    movs	r2, #4
    bl	DrawNumberOnObj
    ldr	r1, =REG_BG1HOFS
    movs	r0, #208
    strh	r0, [r1, #0]
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r3, [r1, #8]
    orr	r0, r3
    strb	r0, [r1, #8]
    ldr	r0, =VRAM + 0xC000
    movs	r1, #32
    bl	FastClearMemory
    movs	r0, #64
    movs	r1, #2
    bl	InitTextCanvas
    ldrh	r2, [r4, #8]
    lsl	r3, r2, #20
    ldr	r1, =card_total_number
    lsr	r0, r3, #20
    ldrh	r1, [r1, #0]
    cmp	r0, r1
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =ScreenWork_unk_8_0_MASK
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_4
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =card_name_offsets_jp
    lsr	r0, r3, #18
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r1, =card_name_offsets_lookup
    ldr	r0, =ScreenWork
    ldrh	r0, [r0, #8]
    lsl	r0, r0, #20
    lsr	r0, r0, #18
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_5:
    add	r5, r1, r0
    add	r0, r5, #0
    bl	GetTextWidth
    add	r1, r0, #0
    movs	r0, #7
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    add	r0, r1, #0
    cmp	r1, #0
    bge	.L_skip_7
    add	r0, r1, #7
.L_skip_7:
    asr	r0, r0, #3
    add	r2, r0, #1
    b	.L_skip_8
    .ltorg
.L_skip_6:
    add	r0, r1, #0
    cmp	r1, #0
    bge	.L_skip_9
    add	r0, r1, #7
.L_skip_9:
    asr	r2, r0, #3
.L_skip_8:
    cmp	r1, #189
    ble	.L_skip_10
    ldr	r1, =ScreenWork
    movs	r0, #1
    ldrb	r7, [r1, #23]
    orr	r0, r7
    strb	r0, [r1, #23]
    movs	r0, #0
    strb	r2, [r1, #21]
    strb	r0, [r1, #22]
    movs	r0, #208
    strb	r0, [r1, #20]
.L_skip_10:
    ldr	r4, =PLTT + 0x2
    movs	r0, #0
    strh	r0, [r4, #0]
    cmp	r6, #0
    bne	.L_skip_11
    ldr	r4, =ScreenWork
    ldrh	r1, [r4, #8]
    lsl	r0, r1, #20
    lsr	r0, r0, #20
    bl	GetCardLimit
    movs	r1, #3
    and	r0, r1
    lsl	r0, r0, #1
    movs	r1, #7
    neg	r1, r1
    ldrb	r2, [r4, #23]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r4, #23]
.L_skip_11:
    ldr	r2, =0x00002001
    movs	r0, #2
    movs	r1, #2
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #2
    movs	r1, #2
    movs	r2, #7
    add	r3, r5, #0
    bl	DrawText
    ldr	r0, =VRAM + 0xC020
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r4, =VRAM + 0xC00
    movs	r0, #1
    movs	r7, #0
    movs	r5, #1
.L_loop_2:
    add	r6, r4, #0
    add	r6, #64
    add	r2, r4, #0
    add	r4, #48
    add	r3, r2, #0
    add	r3, #62
.L_loop:
    cmp	r2, r4
    bgt	.L_skip_12
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r2, #0]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    strh	r7, [r2, #0]
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_skip_13:
    add	r2, #2
    cmp	r2, r3
    ble	.L_loop
    add	r4, r6, #0
    add	r0, #32
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_2
.L_skip_2:
    ldr	r2, =card_stats
    ldr	r1, =ScreenWork
    ldrh	r7, [r1, #8]
    lsl	r3, r7, #20
    lsr	r0, r3, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r4, #248
    lsl	r4, r4, #17
    and	r0, r4
    lsr	r0, r0, #20
    add	r5, r1, #0
    cmp	r0, #22
    beq	.L_skip_14
    lsr	r0, r3, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    and	r0, r4
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_15
    lsr	r0, r3, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #18
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    movs	r0, #8
    b	.L_skip_16
.L_skip_14:
    movs	r0, #7
.L_skip_16:
    cmp	r0, #8
    bgt	.L_skip_17
    cmp	r0, #7
    blt	.L_skip_17
    ldrh	r5, [r5, #8]
    lsl	r1, r5, #20
    lsr	r0, r1, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r3, #248
    lsl	r3, r3, #17
    and	r0, r3
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_18
    lsr	r0, r1, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    and	r0, r3
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_19
    lsr	r0, r1, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    lsl	r0, r0, #6
    movs	r1, #253
    lsl	r1, r1, #24
    add	r0, r0, r1
    lsr	r0, r0, #24
    b	.L_skip_20
.L_skip_19:
    movs	r0, #5
    b	.L_skip_20
.L_skip_18:
    movs	r0, #4
    b	.L_skip_20
.L_skip_17:
    ldrh	r5, [r5, #8]
    lsl	r1, r5, #20
    lsr	r0, r1, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r3, #248
    lsl	r3, r3, #17
    and	r0, r3
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_21
    lsr	r0, r1, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    and	r0, r3
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_22
    lsr	r0, r1, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #18
    b	.L_skip_20
.L_skip_22:
    movs	r0, #8
    b	.L_skip_20
.L_skip_21:
    movs	r0, #7
.L_skip_20:
    add	r1, r0, #0
    ldr	r0, =OBJ_PLTT + 0x160
    lsl	r1, r1, #5
    ldr	r2, =ui_card_info_frame_small_pal_normal
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x5800
    ldr	r1, =ui_card_info_frame_small
    movs	r2, #8
    movs	r3, #8
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0x180
    ldr	r4, =ScreenWork
    ldrh	r2, [r4, #8]
    lsl	r1, r2, #20
    lsr	r1, r1, #14
    ldr	r2, =card_thumb_palettes
    add	r1, r1, r2
    movs	r2, #64
    bl	LoadDataInWordChuncks
    ldrh	r4, [r4, #8]
    lsl	r0, r4, #20
    lsr	r0, r0, #10
    ldr	r1, =card_thumb_bitmaps
    add	r3, r0, r1
    ldr	r4, =OBJ_VRAM + 0x5900
    movs	r5, #0
    ldr	r7, =0x0000C0C0
    add	r6, r7, #0
    movs	r0, #128
    lsl	r0, r0, #3
    mov	ip, r0
.L_loop_4:
    add	r5, #1
    add	r1, r4, #0
    movs	r2, #127
.L_loop_3:
    ldrh	r7, [r3, #0]
    add	r0, r6, r7
    strh	r0, [r1, #0]
    add	r3, #2
    add	r1, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop_3
    add	r4, ip
    cmp	r5, #3
    ble	.L_loop_4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
