.file "_F_080955A8.S"
.thumb
.balign 4
F_080955A8:
    push	{r4, r5, lr}
    movs	r5, #15
    cmp	r0, #0
    beq	.L_loc_2
    ldr	r0, .L_data_1
    ldr	r1, .L_data_2
    ldr	r2, .L_data_3
    add	r1, r1, r2
    b	.L_loc_3
    .hword 0x0000
.L_data_1:
    .word 0x09802970
.L_data_2:
    .word PromptState
.L_data_3:
    .word PromptState_unk_814_0
.L_loc_2:
    ldr	r0, .L_data_4
    ldr	r1, .L_data_5
    ldr	r3, .L_data_6
    add	r1, r1, r3
.L_loc_3:
    ldrh	r1, [r1, #0]
    add	r1, #1
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r4, [r1, #0]
    ldr	r0, .L_data_7
    ldr	r1, .L_data_8
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, .L_data_5
    ldr	r2, .L_data_9
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    ldr	r3, .L_data_6
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    add	r0, #1
    cmp	r1, r0
    bne	.L_loc_4
    movs	r5, #3
.L_loc_4:
    movs	r0, #26
    movs	r1, #2
    bl	F_080DEE70
    ldr	r2, .L_data_10
    ldr	r0, .L_data_11
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r3, .L_data_12
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    ldr	r2, .L_data_13
    movs	r0, #2
    movs	r1, #2
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #2
    add	r2, r5, #0
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, .L_data_14
    movs	r1, #0
    bl	F_080E0EA4
    pop	{r4, r5}
    pop	{r0}
    bx	r0
.L_data_4:
    .word type_ptr_table_main
.L_data_5:
    .word PromptState
.L_data_6:
    .word PromptState_unk_814_0
.L_data_7:
    .word 0x05000380
.L_data_8:
    .word ui_duel_cursor_pal
.L_data_9:
    .word PromptState_unk_812
.L_data_10:
    .word TextState
.L_data_11:
    .word SaveData
.L_data_12:
    .word font_desc_glyphs
.L_data_13:
    .word 0x0000200B
.L_data_14:
    .word 0x06016800
