.file "_F_080B9D58.S"
.thumb
F_080B9D58:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r7, #2
    cmp	r0, #7
.L_loop:
    bhi	.L_skip
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
.L_case:
    ldr	r6, =str_this_deck_cannot_be_edited
    b	.L_skip_2
    .ltorg
.L_case_2:
    ldr	r6, =str_there_are_not_enough_related_cards
    b	.L_skip_2
    .ltorg
.L_case_3:
    ldr	r6, =str_cannot_move_all_related_cards
    b	.L_skip_2
    .ltorg
.L_case_4:
    ldr	r6, =str_there_are_not_enough_cards_in_the_deck_t
    b	.L_skip_2
    .ltorg
.L_case_5:
    ldr	r6, =str_you_cannot_change_the_number_of_cards_in
    b	.L_skip_2
    .ltorg
.L_case_6:
    ldr	r6, =str_you_have_too_many_forbidden_limited_card
    b	.L_skip_2
    .ltorg
.L_case_7:
    ldr	r6, =str_select_card
    b	.L_skip_2
    .ltorg
.L_case_8:
    ldr	r6, =str_before_duel_select_card_to_ante
.L_skip_2:
    add	r0, r6, #0
    movs	r1, #20
    movs	r2, #10
    movs	r3, #1
    bl	F_080B9C80
    add	r4, r0, #0
    ldr	r0, =str_dbgprint_d_n
    lsr	r5, r4, #16
    add	r1, r5, #0
    bl	Adds4RegistersInStackAndReturns
    ldr	r0, =str_dbgprint2_d_n
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    add	r1, r4, #0
    bl	Adds4RegistersInStackAndReturns
    bl	JustReturnsToo
    cmp	r5, #9
    bls	.L_skip_4
    movs	r7, #0
.L_skip_4:
    ldr	r0, =UnkRam_0203B4F0
    ldr	r1, =ScreenWork
    movs	r2, #144
    lsl	r2, r2, #1
    str	r7, [sp, #0]
    movs	r3, #5
    bl	F_0800457C
    ldr	r0, =0x000A0014
    movs	r1, #0
    add	r2, r6, #0
    bl	F_080046C4
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_18EE_0
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
