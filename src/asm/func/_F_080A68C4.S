.file "_F_080A68C4.S"
.thumb
F_080A68C4:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    add	r4, r5, #0
    add	r4, #88
    movs	r0, #0
    strb	r0, [r4, #0]
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, =str_open_bracket
    add	r0, r4, #0
    bl	StrCopy
    ldr	r1, =str_text_color_2
    add	r0, r4, #0
    bl	StrCat
    movs	r6, #0
    movs	r2, #150
    lsl	r2, r2, #2
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bcc	.L_skip_3
    b	.L_return
.L_skip_3:
    movs	r7, #0
.L_loop:
.ifndef REGION_JP
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_4
.endif
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =0x0000025A
    add	r0, r5, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    bl	CardIdToNumber
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    add	r1, r1, r0
    add	r0, r5, #0
    add	r0, #88
    bl	StrCat
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r2, =0x0000025A
    add	r0, r5, r2
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    bl	CardIdToNumber
.ifdef REGION_JP
    ldr	r1, =card_name_offsets
.else
    ldr	r1, =card_name_offsets - 0x4
.endif
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
    add	r1, r1, r0
    add	r0, r5, #0
    add	r0, #88
    bl	StrCat
.L_skip_5:
    add	r4, r5, #0
    add	r4, #88
    add	r0, r4, #0
    ldr	r1, =str_text_color_7
    bl	StrCat
    add	r0, r4, #0
    ldr	r1, =str_close_bracket
    bl	StrCat
    movs	r1, #150
    lsl	r1, r1, #2
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    sub	r0, #1
    cmp	r6, r0
    bne	.L_skip_6
    add	r0, r4, #0
    ldr	r1, =str_equals_unknown
    bl	StrCat
    b	.L_skip_7
    .ltorg
.L_skip_6:
    add	r0, r4, #0
    ldr	r1, =str_plus_open_bracket
    bl	StrCat
    add	r0, r4, #0
    ldr	r1, =str_text_color_2
    bl	StrCat
.L_skip_7:
    add	r7, #2
    add	r6, #1
    movs	r2, #150
    lsl	r2, r2, #2
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bcc	.L_loop
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r1, =str_quote
    add	r0, r4, #0
    bl	StrCopy
    ldr	r1, =str_text_color_2
    add	r0, r4, #0
    bl	StrCat
    movs	r6, #0
    movs	r1, #150
    lsl	r1, r1, #2
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bcs	.L_return
.ifdef REGION_JP
    ldr	r7, =card_name_offsets
.else
    ldr	r7, =card_name_offsets - 0x4
.endif
.L_loop_2:
    lsl	r1, r6, #1
    ldr	r2, =0x0000025A
    add	r0, r5, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r7
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
    add	r1, r1, r0
    add	r0, r4, #0
    bl	StrCat
    add	r0, r4, #0
    ldr	r1, =str_text_color_7
    bl	StrCat
    add	r0, r4, #0
    ldr	r1, =str_quote
    bl	StrCat
    movs	r1, #150
    lsl	r1, r1, #2
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    sub	r0, #1
    cmp	r6, r0
    bne	.L_skip_8
    add	r0, r4, #0
    ldr	r1, =str_equals_unknown_ascii
    bl	StrCat
    b	.L_skip_9
    .ltorg
.L_skip_8:
    add	r0, r4, #0
    ldr	r1, =str_plus_quote
    bl	StrCat
    add	r0, r4, #0
    ldr	r1, =str_text_color_2
    bl	StrCat
.L_skip_9:
    add	r6, #1
    movs	r2, #150
    lsl	r2, r2, #2
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bcc	.L_loop_2
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
