.file "effectCut5101.S"
.thumb
EffectCut5101:
@ used only by cut card 5101 (Chosen One); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r2, r1, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r3, =EffectContext_handler_step
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    sub	r0, #120
    cmp	r0, #8
    bls	.L_skip_3
    b	.L_skip_2
.L_skip_3:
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
    .word .L_case_9
.L_case_9:
    add	r0, r5, #0
    add	r1, r2, #0
    bl	ConditionCut5101
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    ldr	r0, =str_select_monster_card_in_your_hand
    bl	AskQuestion
.L_loop:
    movs	r0, #127
    b	.L_return
    .ltorg
.L_case_8:
    movs	r0, #1
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop
.L_case_7:
    ldr	r0, =str_select_1_spell_trap_card_in_your_hand
    bl	AskQuestion
.L_loop_2:
    movs	r0, #125
    b	.L_return
    .ltorg
.L_case_6:
    movs	r0, #1
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop_2
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop_2
.L_case_5:
    ldr	r0, =str_select_another_spell_trap_card_in_your_h
    bl	AskQuestion
.L_loop_3:
    movs	r0, #123
    b	.L_return
    .ltorg
.L_case_4:
    movs	r0, #1
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop_3
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop_3
.L_case_3:
    add	r7, r5, #0
    add	r7, #9
    ldr	r6, =UnkRam_020204C8
.L_loop_4:
    bl	Random
    movs	r1, #3
    bl	__modsi3
    add	r4, r0, #0
    ldrb	r0, [r6, #0]
    cmp	r4, r0
    beq	.L_loop_4
    ldr	r0, =EffectContext
    movs	r1, #249
    lsl	r1, r1, #3
    add	r2, r0, r1
    strb	r4, [r2, #0]
    ldr	r3, =EffectContext_unk_7C7
    add	r1, r0, r3
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_5
    sub	r0, #1
    strb	r0, [r1, #0]
    movs	r0, #1
    ldrb	r5, [r5, #0]
    and	r0, r5
    movs	r1, #3
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, =0x00008003
.L_skip_6:
    ldrb	r2, [r2, #0]
    add	r0, r2, r7
    ldrb	r2, [r0, #0]
    add	r0, r1, #0
    movs	r1, #15
    bl	QueueActionParams
    movs	r0, #122
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldrb	r1, [r5, #0]
    movs	r0, #1
    and	r0, r1
    movs	r3, #1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r3, =0x00008001
.L_skip_7:
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    ldrb	r2, [r2, #0]
    add	r0, r2, r7
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #8
    movs	r0, #15
    orr	r2, r0
    add	r0, r3, #0
    bl	QueueActionParams
    movs	r0, #121
    b	.L_return
    .ltorg
.L_case_2:
    movs	r4, #0
    ldr	r6, =UnkRam_020204C8
.L_loop_5:
    ldrb	r0, [r6, #0]
    cmp	r4, r0
    beq	.L_skip_8
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    add	r1, #9
    add	r1, r1, r4
    ldrb	r1, [r1, #0]
    movs	r2, #0
    movs	r3, #0
    bl	F_080195A8
.L_skip_8:
    add	r4, #1
    cmp	r4, #2
    ble	.L_loop_5
    movs	r0, #120
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    movs	r0, #119
    b	.L_return
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
