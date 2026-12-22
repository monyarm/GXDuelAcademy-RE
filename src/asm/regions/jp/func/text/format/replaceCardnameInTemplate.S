.file "replaceCardnameInTemplate.S"
.thumb
.balign 4
ReplaceCardnameInTemplate:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r0
    add	r7, r1, #0
    add	r6, r2, #0
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r9, r3
    movs	r0, #0
    mov	r8, r0
    b	.L_loc_24
.L_loc_2:
    ldrb	r0, [r7, #0]
    cmp	r0, #36
    beq	.L_loc_16
    cmp	r0, #37
    beq	.L_loc_3
    b	.L_loc_23
.L_loc_3:
    add	r7, #1
    ldrb	r1, [r7, #0]
    add	r2, r1, #0
    sub	r2, #48
    add	r0, r1, #0
    sub	r0, #49
    cmp	r0, #3
    bls	.L_loc_5
    cmp	r2, #5
    bne	.L_loc_4
    mov	r1, sl
    ldrh	r4, [r1, #10]
    b	.L_loc_7
.L_loc_4:
    add	r0, r1, #0
    sub	r0, #54
    cmp	r0, #2
    bhi	.L_loc_6
.L_loc_5:
    lsl	r0, r2, #1
    add	r0, sl
    ldrh	r4, [r0, #0]
    b	.L_loc_7
.L_loc_6:
    movs	r4, #0
.L_loc_7:
    add	r7, #1
    mov	r0, r9
    cmp	r0, #1
    bne	.L_loc_8
    movs	r0, #0
    strb	r0, [r6, #0]
    add	r0, r6, #0
    ldr	r1, .L_data_1
    bl	StrCat
    add	r6, #2
    movs	r1, #2
    add	r8, r1
.L_loc_8:
    ldr	r0, .L_data_2
    cmp	r4, r0
    bhi	.L_loc_11
    cmp	r4, #9
    bhi	.L_loc_9
    ldr	r1, .L_data_3
    lsl	r0, r4, #2
    b	.L_loc_10
    .hword 0x0000
.L_data_1:
    .word str_text_color_2
.L_data_2:
    .word SysState_unk_3E7_0
.L_data_3:
    .word 0x09802970
.L_loc_9:
    add	r0, r4, #0
    sub	r0, #100
    cmp	r0, #29
    bhi	.L_loc_15
    ldr	r1, .L_data_4
    lsl	r0, r0, #2
.L_loc_10:
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    b	.L_loc_15
    .hword 0x0000   @ pad
.L_data_4:
    .word type_ptr_table_main
.L_loc_11:
    ldr	r1, .L_data_5
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_12
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    ldr	r1, .L_data_6
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_7
    b	.L_loc_13
    .hword 0x0000
.L_data_5:
    .word SaveData
.L_data_6:
    .word card_name_offsets_jp
.L_data_7:
    .word card_names_jp
.L_loc_12:
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    ldr	r1, .L_data_8
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_9
.L_loc_13:
    add	r5, r1, r0
    b	.L_loc_15
.L_data_8:
    .word card_name_offsets
.L_data_9:
    .word card_names
.L_loc_14:
    strb	r0, [r6, #0]
    add	r5, #1
    add	r6, #1
.L_loc_15:
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    bne	.L_loc_14
    b	.L_loc_22
.L_loc_16:
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #5
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    lsl	r4, r0, #3
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    movs	r0, #100
    mul	r0, r1
    add	r4, r4, r0
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    add	r4, r4, r0
    add	r7, #1
    add	r0, r4, #0
    sub	r0, #48
    ldrb	r1, [r7, #0]
    add	r4, r1, r0
    mov	r0, r9
    cmp	r0, #1
    bne	.L_loc_17
    movs	r0, #0
    strb	r0, [r6, #0]
    add	r0, r6, #0
    ldr	r1, .L_data_10
    bl	StrCat
    add	r6, #2
    movs	r1, #2
    add	r8, r1
.L_loc_17:
    ldr	r1, .L_data_11
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_18
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    ldr	r1, .L_data_12
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_13
    b	.L_loc_19
.L_data_10:
    .word str_text_color_2
.L_data_11:
    .word SaveData
.L_data_12:
    .word card_name_offsets_jp
.L_data_13:
    .word card_names_jp
.L_loc_18:
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    ldr	r1, .L_data_14
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_15
.L_loc_19:
    add	r5, r1, r0
    b	.L_loc_21
.L_data_14:
    .word card_name_offsets
.L_data_15:
    .word card_names
.L_loc_20:
    strb	r0, [r6, #0]
    add	r5, #1
    add	r6, #1
.L_loc_21:
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    bne	.L_loc_20
.L_loc_22:
    add	r0, r5, #0
    bl	StringLength
    add	r8, r0
    mov	r0, r9
    cmp	r0, #1
    bne	.L_loc_24
    movs	r0, #0
    strb	r0, [r6, #0]
    add	r0, r6, #0
    ldr	r1, .L_data_16
    bl	StrCat
    add	r6, #2
    movs	r1, #2
    add	r8, r1
    b	.L_loc_24
    .hword 0x0000   @ pad
.L_data_16:
    .word str_text_color_7
.L_loc_23:
    strb	r0, [r6, #0]
    add	r7, #1
    add	r6, #1
    movs	r0, #1
    add	r8, r0
.L_loc_24:
    ldrb	r0, [r7, #0]
    cmp	r0, #0
    beq	.L_loc_25
    b	.L_loc_2
.L_loc_25:
    movs	r0, #0
    strb	r0, [r6, #0]
    movs	r1, #1
    add	r8, r1
    mov	r0, r8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
