.file "_F_080A68C4.S"
.thumb
.balign 4
F_080A68C4:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, .L_data_1
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    add	r4, r5, #0
    add	r4, #88
    movs	r0, #0
    strb	r0, [r4, #0]
    ldr	r0, .L_data_2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    beq	.L_loc_2
    b	.L_loc_9
.L_loc_2:
    ldr	r1, .L_data_3
    add	r0, r4, #0
    bl	StrCopy
    ldr	r1, .L_data_4
    add	r0, r4, #0
    bl	StrCat
    movs	r6, #0
    movs	r2, #150
    lsl	r2, r2, #2
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bcc	.L_loc_3
    b	.L_loc_13
.L_loc_3:
    movs	r7, #0
.L_loc_4:
    ldr	r1, .L_data_5
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_5
    ldr	r1, .L_data_6
    add	r0, r5, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    bl	CardIdToNumber
    ldr	r1, .L_data_7
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_8
    add	r1, r1, r0
    add	r0, r5, #0
    add	r0, #88
    bl	StrCat
    b	.L_loc_6
    .hword 0x0000
.L_data_1:
    .word SysState
.L_data_2:
    .word rom_game_code + 0x2
.L_data_3:
    .word str_open_bracket
.L_data_4:
    .word str_text_color_2
.L_data_5:
    .word SaveData
.L_data_6:
    .word 0x0000025A
.L_data_7:
    .word card_name_offsets_jp
.L_data_8:
    .word card_names_jp
.L_loc_5:
    ldr	r2, .L_data_9
    add	r0, r5, r2
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    bl	CardIdToNumber
    ldr	r1, .L_data_10
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_11
    add	r1, r1, r0
    add	r0, r5, #0
    add	r0, #88
    bl	StrCat
.L_loc_6:
    add	r4, r5, #0
    add	r4, #88
    add	r0, r4, #0
    ldr	r1, .L_data_12
    bl	StrCat
    add	r0, r4, #0
    ldr	r1, .L_data_13
    bl	StrCat
    movs	r1, #150
    lsl	r1, r1, #2
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    sub	r0, #1
    cmp	r6, r0
    bne	.L_loc_7
    add	r0, r4, #0
    ldr	r1, .L_data_14
    bl	StrCat
    b	.L_loc_8
    .hword 0x0000
.L_data_9:
    .word 0x0000025A
.L_data_10:
    .word card_name_offsets
.L_data_11:
    .word card_names
.L_data_12:
    .word str_text_color_7
.L_data_13:
    .word str_close_bracket
.L_data_14:
    .word str_equals_unknown
.L_loc_7:
    add	r0, r4, #0
    ldr	r1, .L_data_15
    bl	StrCat
    add	r0, r4, #0
    ldr	r1, .L_data_16
    bl	StrCat
.L_loc_8:
    add	r7, #2
    add	r6, #1
    movs	r2, #150
    lsl	r2, r2, #2
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bcc	.L_loc_4
    b	.L_loc_13
    .hword 0x0000
.L_data_15:
    .word str_plus_open_bracket
.L_data_16:
    .word str_text_color_2
.L_loc_9:
    ldr	r1, .L_data_17
    add	r0, r4, #0
    bl	StrCopy
    ldr	r1, .L_data_18
    add	r0, r4, #0
    bl	StrCat
    movs	r6, #0
    movs	r1, #150
    lsl	r1, r1, #2
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bcs	.L_loc_13
    ldr	r7, .L_data_19
.L_loc_10:
    lsl	r1, r6, #1
    ldr	r2, .L_data_20
    add	r0, r5, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r7
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_21
    add	r1, r1, r0
    add	r0, r4, #0
    bl	StrCat
    add	r0, r4, #0
    ldr	r1, .L_data_22
    bl	StrCat
    add	r0, r4, #0
    ldr	r1, .L_data_17
    bl	StrCat
    movs	r1, #150
    lsl	r1, r1, #2
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    sub	r0, #1
    cmp	r6, r0
    bne	.L_loc_11
    add	r0, r4, #0
    ldr	r1, .L_data_23
    bl	StrCat
    b	.L_loc_12
.L_data_17:
    .word str_quote
.L_data_18:
    .word str_text_color_2
.L_data_19:
    .word card_name_offsets
.L_data_20:
    .word 0x0000025A
.L_data_21:
    .word card_names
.L_data_22:
    .word str_text_color_7
.L_data_23:
    .word str_equals_unknown_ascii
.L_loc_11:
    add	r0, r4, #0
    ldr	r1, .L_data_24
    bl	StrCat
    add	r0, r4, #0
    ldr	r1, .L_data_25
    bl	StrCat
.L_loc_12:
    add	r6, #1
    movs	r2, #150
    lsl	r2, r2, #2
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bcc	.L_loc_10
.L_loc_13:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
.L_data_24:
    .word str_plus_quote
.L_data_25:
    .word str_text_color_2
