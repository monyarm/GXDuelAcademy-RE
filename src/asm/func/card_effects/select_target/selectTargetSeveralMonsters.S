.file "selectTargetSeveralMonsters.S"
.thumb
SelectTargetSeveralMonsters:
    push	{r4, r5, r6, lr}
    sub	sp, #8
    add	r5, r0, #0
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r2, #1
    neg	r2, r2
    add	r0, r5, #0
    movs	r1, #1
    bl	F_08072D44
    add	r4, r0, #0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    cmp	r4, #255
    beq	.L_skip_2
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r5, #0
    movs	r1, #1
    add	r2, r4, #0
    bl	F_08072D44
    add	r1, r0, #0
    cmp	r1, #255
    beq	.L_skip_2
    add	r0, r5, #0
    bl	F_08051680
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    movs	r6, #248
    lsl	r6, r6, #3
    add	r4, r0, r6
    ldr	r3, [r4, #0]
    lsl	r2, r3, #14
    lsr	r1, r2, #24
    cmp	r1, #1
    beq	.L_skip_3
    cmp	r1, #1
    bgt	.L_skip_4
    cmp	r1, #0
    beq	.L_skip_5
    b	.L_skip_6
    .ltorg
.L_skip_4:
    cmp	r1, #2
    beq	.L_skip_7
    cmp	r1, #3
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    b	.L_skip_6
.L_skip_5:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    movs	r0, #15
    str	r0, [sp, #0]
    str	r1, [sp, #4]
    movs	r0, #0
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip_10
    ldr	r0, =str_there_is_no_card_that_can_be_the_target
    bl	AskQuestion
.L_skip_2:
    movs	r0, #1
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r0, =str_will_you_return_a_monster_to_the_hand
    bl	AskYesOrNoQuestion
.L_loop:
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
.L_loop_4:
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, [pc, #16]
    ldr	r6, =0x00000816
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =str_select_monster_to_return_to_the_hand
    bl	AskQuestion
    b	.L_loop
    ldrb	r0, [r2, #3]
    lsl	r2, r0, #8
    .ltorg
.L_skip_7:
    ldr	r0, =SysState
    movs	r6, #164
    lsl	r6, r6, #1
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_12
    lsr	r0, r2, #24
    sub	r0, #2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #10
    ldr	r1, =0xFFFC03FF
    and	r1, r3
    orr	r1, r0
    str	r1, [r4, #0]
    b	.L_skip_6
    .ltorg
.L_skip_12:
    ldr	r0, [pc, #144]
    bl	F_08009094
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_skip_6
.L_skip_13:
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    ldrb	r2, [r5, #8]
    lsl	r0, r2, #28
    lsr	r6, r0, #28
    movs	r2, #0
    cmp	r2, r6
    bge	.L_skip_14
    add	r3, r5, #0
    add	r3, #9
.L_loop_2:
    add	r0, r3, r2
    ldrb	r0, [r0, #0]
    cmp	r1, r0
    beq	.L_skip_15
    add	r2, #1
    cmp	r2, r6
    blt	.L_loop_2
.L_skip_14:
    add	r0, r5, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_16
    movs	r0, #15
    str	r0, [sp, #0]
    movs	r0, #0
    str	r0, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r1, r6, #1
    cmp	r0, r1
    beq	.L_skip_2
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    movs	r0, #144
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_17
    ldr	r0, =CARD_HADE_HANE
    cmp	r1, r0
    beq	.L_skip_18
    b	.L_skip_2
    lsl	r0, r6, #3
    lsl	r0, r6, #3
    .ltorg
.L_skip_17:
    cmp	r6, #0
    ble	.L_skip_19
    b	.L_skip_2
.L_skip_19:
    ldr	r2, =EffectContext
    movs	r6, #248
    lsl	r6, r6, #3
    add	r2, r2, r6
.L_loop_3:
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    cmp	r6, #1
    ble	.L_skip_20
    b	.L_skip_2
.L_skip_20:
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    b	.L_loop_3
    .ltorg
.L_skip_16:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_skip_6
.L_skip_9:
    ldr	r0, =str_will_you_return_another_monster_to_the_h
    bl	AskYesOrNoQuestion
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #3
    b	.L_loop_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_6:
    movs	r0, #0
.L_skip_11:
    add	sp, #8
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
