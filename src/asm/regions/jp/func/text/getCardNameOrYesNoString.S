.file "getCardNameOrYesNoString.S"
.thumb
.balign 4
GetCardNameOrYesNoString:
    push	{lr}
    add	r2, r0, #0
    cmp	r2, #0
    beq	.L_loc_2
    cmp	r2, #1
    beq	.L_loc_3
    ldr	r1, .L_data_1
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_4
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    ldr	r1, .L_data_2
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, .L_data_3
    b	.L_loc_5
    .hword 0x0000
.L_data_1:
    .word SaveData
.L_data_2:
    .word card_name_offsets
.L_data_3:
    .word card_names
.L_loc_2:
    ldr	r0, .L_data_4
    b	.L_loc_6
.L_data_4:
    .word str_yes
.L_loc_3:
    ldr	r0, .L_data_5
    b	.L_loc_6
.L_data_5:
    .word str_no
.L_loc_4:
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    ldr	r1, .L_data_6
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, .L_data_7
.L_loc_5:
    add	r0, r0, r1
.L_loc_6:
    pop	{r1}
    bx	r1
    .hword 0x0000
.L_data_6:
    .word card_name_offsets_jp
.L_data_7:
    .word card_names_jp
