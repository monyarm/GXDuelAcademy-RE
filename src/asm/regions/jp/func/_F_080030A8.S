.file "_F_080030A8.S"
.thumb
.balign 4
F_080030A8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    movs	r0, #0
    mov	sl, r0
    movs	r7, #2
    movs	r1, #1
    mov	r9, r1
    movs	r3, #0
    str	r3, [sp, #0]
    ldr	r2, .L_data_1
    ldrb	r1, [r2, #0]
    and	r7, r1
    cmp	r7, #0
    beq	.L_loc_3
    mov	r0, r9
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_2
    ldr	r0, [r2, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    bl	GetTokenNameKana
    add	r6, r0, #0
    b	.L_loc_6
    .hword 0x0000   @ pad
.L_data_1:
    .word UnkRam_0200A240
.L_loc_2:
    ldr	r0, [r2, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    bl	GetTokenName
    add	r6, r0, #0
    b	.L_loc_6
.L_loc_3:
    mov	r0, r9
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_4
    ldr	r1, .L_data_2
    ldr	r0, [r2, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_3
    b	.L_loc_5
.L_data_2:
    .word card_name_offsets_jp
.L_data_3:
    .word card_names_jp
.L_loc_4:
    ldr	r1, .L_data_4
    ldr	r0, [r2, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_5
.L_loc_5:
    add	r6, r1, r0
.L_loc_6:
    ldr	r0, .L_data_6
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_loc_8
    add	r4, r6, #0
    ldr	r2, .L_data_7
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r2, #8]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r1, .L_data_8
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    movs	r3, #0
    mov	sl, r3
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_loc_10
.L_loc_7:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #8
    ldrb	r3, [r4, #1]
    orr	r0, r3
    bl	F_080DE6C8
    add	sl, r0
    add	r4, #2
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loc_7
    b	.L_loc_10
    .hword 0x0000
.L_data_4:
    .word card_name_offsets
.L_data_5:
    .word card_names
.L_data_6:
    .word rom_game_code + 0x2
.L_data_7:
    .word TextState
.L_data_8:
    .word font_desc_glyphs
.L_loc_8:
    add	r4, r6, #0
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_loc_10
    ldr	r5, .L_data_9
    ldr	r2, .L_data_10
    movs	r0, #3
    neg	r0, r0
    add	r7, r0, #0
.L_loc_9:
    ldrb	r1, [r4, #0]
    ldr	r0, .L_data_11
    add	r0, r1, r0
    ldrb	r0, [r0, #0]
    ldrb	r0, [r5, #8]
    and	r0, r7
    strb	r0, [r5, #8]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r5, #4]
    str	r2, [sp, #4]
    bl	F_080DE6B8
    mov	r1, sl
    add	r1, #1
    add	r1, r1, r0
    mov	sl, r1
    add	r4, #1
    ldrb	r0, [r4, #0]
    ldr	r2, [sp, #4]
    cmp	r0, #0
    bne	.L_loc_9
.L_loc_10:
    ldr	r0, .L_data_12
    mov	r1, sl
    str	r1, [r0, #20]
    ldr	r0, .L_data_13
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_loc_14
    ldr	r2, .L_data_9
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #8]
    and	r0, r3
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r1, .L_data_10
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    mov	r0, sl
    cmp	r0, #223
    bgt	.L_loc_11
    lsr	r0, r0, #31
    add	r0, sl
    asr	r0, r0, #1
    movs	r1, #120
    sub	r7, r1, r0
    movs	r0, #32
    movs	r1, #2
    bl	F_080DEE70
    b	.L_loc_12
.L_data_9:
    .word TextState
.L_data_10:
    .word font_desc_glyphs
.L_data_11:
    .word toupper_table
.L_data_12:
    .word UnkRam_0200A240
.L_data_13:
    .word rom_game_code + 0x2
.L_loc_11:
    movs	r7, #2
    movs	r0, #64
    movs	r1, #2
    bl	F_080DEE70
    movs	r1, #1
    str	r1, [sp, #0]
.L_loc_12:
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    bne	.L_loc_13
    b	.L_loc_20
.L_loc_13:
    ldrb	r3, [r6, #0]
    lsl	r4, r3, #8
    ldrb	r0, [r6, #1]
    orr	r4, r0
    add	r0, r4, #0
    bl	F_080DE6C8
    add	r5, r0, #0
    add	r0, r4, #0
    add	r1, r7, #0
    mov	r2, r9
    ldr	r3, .L_data_14
    bl	F_080DFB34
    add	r0, r4, #0
    add	r1, r7, #0
    mov	r2, r9
    movs	r3, #7
    bl	F_080DFB34
    add	r7, r7, r5
    add	r6, #2
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    bne	.L_loc_13
    b	.L_loc_20
    .hword 0x0000   @ pad
.L_data_14:
    .word 0x00002008
.L_loc_14:
    mov	r8, r6
    ldr	r2, .L_data_15
    movs	r1, #2
    ldrb	r3, [r2, #8]
    orr	r1, r3
    strb	r1, [r2, #8]
    ldr	r3, .L_data_16
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    mov	r0, sl
    cmp	r0, #223
    bgt	.L_loc_15
    lsr	r0, r0, #31
    add	r0, sl
    asr	r0, r0, #1
    movs	r1, #120
    sub	r7, r1, r0
    movs	r0, #32
    movs	r1, #2
    bl	F_080DEE70
    b	.L_loc_16
.L_data_15:
    .word TextState
.L_data_16:
    .word font_desc_glyphs
.L_loc_15:
    movs	r7, #2
    movs	r0, #64
    movs	r1, #2
    bl	F_080DEE70
    movs	r1, #1
    str	r1, [sp, #0]
.L_loc_16:
    mov	r3, r8
    ldrb	r0, [r3, #0]
    cmp	r0, #0
    beq	.L_loc_20
    ldr	r6, .L_data_17
    ldr	r0, .L_data_18
    mov	sl, r0
.L_loc_17:
    mov	r1, r8
    ldrb	r5, [r1, #0]
    ldr	r0, .L_data_19
    add	r0, r5, r0
    ldrb	r3, [r0, #0]
    cmp	r3, r5
    beq	.L_loc_18
    ldrb	r5, [r0, #0]
    movs	r1, #3
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r3, [r6, #8]
    and	r0, r3
    strb	r0, [r6, #8]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, sl
    ldr	r0, [r0, #0]
    str	r0, [r6, #4]
    movs	r0, #3
    mov	r9, r0
    b	.L_loc_19
    .hword 0x0000
.L_data_17:
    .word TextState
.L_data_18:
    .word font_desc_glyphs
.L_data_19:
    .word toupper_table
.L_loc_18:
    movs	r0, #2
    ldrb	r1, [r6, #8]
    orr	r0, r1
    strb	r0, [r6, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, sl
    ldr	r0, [r1, #0]
    str	r0, [r6, #4]
    movs	r3, #2
    mov	r9, r3
.L_loc_19:
    bl	F_080DE6B8
    add	r4, r0, #0
    add	r4, #1
    add	r0, r5, #0
    add	r1, r7, #0
    mov	r2, r9
    ldr	r3, .L_data_20
    bl	F_080DFB58
    add	r0, r5, #0
    add	r1, r7, #0
    mov	r2, r9
    movs	r3, #7
    bl	F_080DFB58
    add	r7, r7, r4
    movs	r0, #1
    add	r8, r0
    mov	r1, r8
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_loc_17
.L_loc_20:
    ldr	r0, .L_data_21
    movs	r1, #15
    bl	F_080E0A84
    ldr	r3, [sp, #0]
    cmp	r3, #0
    beq	.L_loc_24
    movs	r4, #193
    lsl	r4, r4, #1
    movs	r1, #0
    ldr	r6, .L_data_22
.L_loc_21:
    add	r0, r1, #0
    add	r0, #18
    lsl	r0, r0, #16
    lsr	r0, r0, #10
    ldr	r3, .L_data_23
    add	r2, r0, r3
    add	r5, r1, #1
    movs	r3, #31
.L_loc_22:
    add	r1, r4, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loc_22
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    movs	r3, #31
.L_loc_23:
    add	r1, r4, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loc_23
    add	r1, r5, #0
    cmp	r1, #1
    ble	.L_loc_21
    b	.L_loc_26
.L_data_20:
    .word 0x00002008
.L_data_21:
    .word 0x06007040
.L_data_22:
    .word UnkRam_0200A240
.L_data_23:
    .word 0x06000800
.L_loc_24:
    ldr	r1, .L_data_24
    movs	r3, #0
    ldr	r6, .L_data_25
    movs	r0, #193
    lsl	r0, r0, #1
    add	r2, r0, #0
.L_loc_25:
    add	r0, r3, r2
    strh	r0, [r1, #0]
    add	r1, #2
    add	r3, #1
    cmp	r3, #127
    ble	.L_loc_25
.L_loc_26:
    movs	r1, #0
    str	r1, [r6, #24]
    ldr	r0, .L_data_26
    strh	r1, [r0, #0]
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
.L_data_24:
    .word 0x06000C80
.L_data_25:
    .word UnkRam_0200A240
.L_data_26:
    .word REG_BG1HOFS
