.file "getCardNameOrYesNoString.S"
.thumb
GetCardNameOrYesNoString:
    push	{lr}
    add	r2, r0, #0
    cmp	r2, #0
    beq	.L_skip
    cmp	r2, #1
    beq	.L_skip_2
.ifndef REGION_JP
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_3
.endif
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
.ifdef REGION_JP
    bne	.L_skip_4
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    ldr	r1, =card_name_offsets
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, =card_names
    b	.L_skip_5
.else
    beq	.L_skip_3
    b	.L_skip_4
.endif
    .ltorg
.L_skip:
    ldr	r0, =str_yes
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r0, =str_no
    b	.L_return
    .ltorg
.L_skip_4:
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, =card_names_jp
.ifndef REGION_JP
    b	.L_skip_5
    .ltorg
.L_skip_3:
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    ldr	r1, =card_name_offsets - 0x4
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, =card_names
.endif
.L_skip_5:
    add	r0, r0, r1
.L_return:
    pop	{r1}
    bx	r1
    .ltorg
