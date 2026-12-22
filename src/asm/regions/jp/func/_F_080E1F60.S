.file "_F_080E1F60.S"
.thumb
.balign 4
F_080E1F60:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    movs	r6, #0
    b	.L_loc_5
.L_loc_2:
    cmp	r0, #37
    bne	.L_loc_4
    ldrb	r0, [r4, #1]
    cmp	r0, #99
    bne	.L_loc_4
    add	r4, #2
    ldr	r1, .L_data_1
    movs	r2, #3
.L_loc_3:
    lsl	r0, r6, #2
    add	r0, r0, r6
    lsl	r6, r0, #1
    add	r0, r6, #0
    sub	r0, #48
    ldrb	r3, [r4, #0]
    add	r6, r3, r0
    add	r4, #1
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loc_3
    movs	r0, #0
    strb	r0, [r5, #0]
    add	r0, r5, #0
    bl	StrCat
    lsl	r0, r6, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    ldr	r1, .L_data_2
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_3
    add	r1, r1, r0
    add	r0, r5, #0
    bl	StrCat
    add	r0, r5, #0
    ldr	r1, .L_data_4
    bl	StrCat
    add	r0, r5, #0
    add	r1, r4, #0
    bl	StrCat
    b	.L_loc_6
.L_data_1:
    .word str_item_9
.L_data_2:
    .word card_name_offsets
.L_data_3:
    .word card_names
.L_data_4:
    .word str_item_9 + 0x4
.L_loc_4:
    ldrb	r0, [r4, #0]
    strb	r0, [r5, #0]
    add	r4, #1
    add	r5, #1
.L_loc_5:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loc_2
.L_loc_6:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
