.file "_F_080026DC.S"
.thumb
.balign 4
F_080026DC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    movs	r0, #13
    mov	sl, r0
    movs	r1, #1
    mov	r9, r1
    ldr	r3, .L_data_1
    movs	r1, #2
    ldrb	r0, [r3, #8]
    orr	r1, r0
    strb	r1, [r3, #8]
    ldr	r4, .L_data_2
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    str	r0, [r3, #4]
    ldr	r0, .L_data_3
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_loc_9
    ldr	r0, .L_data_4
    ldrb	r1, [r0, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_2
    mov	r0, r9
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_2
    ldr	r0, .L_data_5
    lsl	r2, r2, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_6
    b	.L_loc_3
    .hword 0x0000
.L_data_1:
    .word TextState
.L_data_2:
    .word font_desc_glyphs
.L_data_3:
    .word rom_game_code + 0x2
.L_data_4:
    .word UnkRam_0200A240
.L_data_5:
    .word card_name_offsets_jp
.L_data_6:
    .word card_names_jp
.L_loc_2:
    ldr	r0, .L_data_7
    lsl	r2, r2, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_8
.L_loc_3:
    add	r4, r1, r0
    mov	r8, r2
    movs	r7, #1
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loc_4
    b	.L_loc_16
.L_loc_4:
    ldr	r0, .L_data_9
    add	r8, r0
.L_loc_5:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #8
    ldrb	r1, [r4, #1]
    orr	r0, r1
    add	r5, r0, #0
    bl	F_080DE6C8
    mov	r1, sl
    add	r6, r1, r0
    cmp	r6, #92
    bgt	.L_loc_7
    mov	r0, r8
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    lsr	r1, r1, #20
    movs	r3, #7
    cmp	r1, #20
    bhi	.L_loc_6
    movs	r3, #8
.L_loc_6:
    add	r0, r5, #0
    mov	r1, sl
    mov	r2, r9
    bl	F_080DFB34
    mov	sl, r6
    b	.L_loc_8
.L_data_7:
    .word card_name_offsets
.L_data_8:
    .word card_names
.L_data_9:
    .word card_stats
.L_loc_7:
    movs	r7, #0
.L_loc_8:
    add	r4, #2
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_loc_16
    cmp	r7, #0
    bne	.L_loc_5
    b	.L_loc_16
.L_loc_9:
    ldr	r0, .L_data_10
    lsl	r2, r2, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_11
    add	r6, r1, r0
    movs	r1, #1
    str	r1, [sp, #0]
    ldrb	r0, [r6, #0]
    mov	r8, r2
    cmp	r0, #0
    beq	.L_loc_16
    add	r7, r3, #0
.L_loc_10:
    ldrb	r5, [r6, #0]
    ldr	r0, .L_data_12
    add	r0, r5, r0
    ldrb	r1, [r0, #0]
    cmp	r1, r5
    beq	.L_loc_11
    ldrb	r5, [r0, #0]
    movs	r1, #3
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r1, [r7, #8]
    and	r0, r1
    strb	r0, [r7, #8]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    ldr	r1, .L_data_13
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r7, #4]
    movs	r0, #2
    mov	r9, r0
    b	.L_loc_12
.L_data_10:
    .word card_name_offsets
.L_data_11:
    .word card_names
.L_data_12:
    .word toupper_table
.L_data_13:
    .word font_desc_glyphs
.L_loc_11:
    movs	r0, #2
    ldrb	r1, [r7, #8]
    orr	r0, r1
    strb	r0, [r7, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    ldr	r0, .L_data_14
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    str	r0, [r7, #4]
    movs	r1, #1
    mov	r9, r1
.L_loc_12:
    bl	F_080DE6B8
    mov	r1, sl
    add	r4, r1, r0
    cmp	r4, #92
    bgt	.L_loc_14
    ldr	r0, .L_data_15
    add	r0, r8
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    lsr	r1, r1, #20
    movs	r3, #7
    cmp	r1, #20
    bhi	.L_loc_13
    movs	r3, #8
.L_loc_13:
    add	r0, r5, #0
    mov	r1, sl
    mov	r2, r9
    bl	F_080DFB58
    mov	sl, r4
    b	.L_loc_15
    .hword 0x0000
.L_data_14:
    .word font_desc_glyphs
.L_data_15:
    .word card_stats
.L_loc_14:
    movs	r0, #0
    str	r0, [sp, #0]
.L_loc_15:
    add	r6, #1
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_loc_16
    ldr	r1, [sp, #0]
    cmp	r1, #0
    bne	.L_loc_10
.L_loc_16:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
