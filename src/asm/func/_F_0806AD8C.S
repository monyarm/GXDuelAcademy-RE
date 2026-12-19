.file "_F_0806AD8C.S"
.thumb
F_0806AD8C:
    push	{r4, r5, r6, r7, lr}
    add	r3, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    ldr	r6, =PlayerDuelData
    ldr	r0, =0x00005654
    add	r5, r6, r0
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    ldr	r0, =DuelState
    ldr	r0, [r0, #36]
    lsl	r0, r0, #13
    lsr	r2, r0, #24
    ldr	r1, =UnkRam_020278A6 - PlayerDuelData
    add	r0, r6, r1
    strh	r2, [r0, #0]
    ldr	r0, =0x00005641
    add	r1, r6, r0
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #1
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    add	r3, r6, #0
    cmp	r2, #255
    beq	.L_skip_5
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r3, #0
    beq	.L_skip_7
    ldr	r0, =table_17D621C + 0x190
    bl	Adds4RegistersInStackAndReturns
    bl	JustReturnsToo
    add	r0, r4, #0
    movs	r1, #0
    bl	F_08072ECC
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =DuelState
    ldr	r0, [r0, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldr	r2, =UnkRam_020278A6 - PlayerDuelData
    add	r1, r6, r2
    strh	r0, [r1, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_THE_SHALLOW_GRAVE
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #42
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_GILASAURUS
    cmp	r1, r0
    beq	.L_skip_11
    b	.L_skip_4
    .ltorg
.L_skip_10:
    ldr	r0, =str_select_monster_in_the_list_to_play_from
    b	.L_skip_12
    .ltorg
.L_skip_8:
    ldr	r0, =str_select_monster_in_the_list_to_set_from_t
    b	.L_skip_12
    .ltorg
.L_skip_11:
    ldr	r0, =str_select_monster_in_the_list_to_special_su
.L_skip_12:
    bl	AskQuestion
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005654
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    add	r0, r3, #0
    movs	r1, #18
    add	r3, r7, #0
    bl	FusionSummonDialogue
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_6:
    lsr	r0, r2, #7
    movs	r1, #1
    eor	r0, r1
    lsl	r0, r0, #7
    movs	r1, #127
    and	r1, r2
    orr	r1, r0
    b	.L_skip_13
.L_skip_5:
    movs	r1, #255
.L_skip_13:
    ldr	r2, =0x00005656
    add	r0, r3, r2
    strh	r1, [r0, #0]
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
