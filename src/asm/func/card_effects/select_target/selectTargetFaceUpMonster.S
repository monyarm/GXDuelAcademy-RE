.file "selectTargetFaceUpMonster.S"
.thumb
SelectTargetFaceUpMonster:
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r4, #16
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    movs	r2, #1
    neg	r2, r2
    add	r0, r5, #0
    movs	r1, #1
    bl	F_08072AD8
    add	r1, r0, #0
    add	r0, r4, #0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    cmp	r1, #255
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    add	r0, r5, #0
    bl	SelectEffectTarget
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_THE_RELIABLE_GUARDIAN
    cmp	r1, r0
    beq	.L_skip_6
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #56
    cmp	r1, r0
    beq	.L_skip_6
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #1
    b	.L_skip_9
    .ltorg
.L_skip_8:
    ldr	r0, =0x00001329
.L_skip_9:
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_11
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_DEAL_OF_PHANTOM
    cmp	r1, r0
    beq	.L_skip_10
    cmp	r1, r0
    bgt	.L_skip_12
    ldr	r0, =CARD_SNAKE_FANG
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_RYU_KISHIN_CLOWN
    cmp	r1, r0
    beq	.L_skip_14
    ldr	r0, =CARD_RISING_ENERGY
    cmp	r1, r0
    bne	.L_skip_11
.L_skip_10:
    ldr	r0, =str_select_monster_to_increase_atk
    bl	AskQuestion
    b	.L_skip_15
    .ltorg
.L_skip_6:
    ldr	r0, =str_select_monster_to_increase_def
    bl	AskQuestion
    b	.L_skip_15
    .ltorg
.L_skip_13:
    ldr	r0, =str_select_monster_to_decrease_def
    bl	AskQuestion
    b	.L_skip_15
    .ltorg
.L_skip_14:
    ldr	r0, =str_select_monster_to_change_position
    bl	AskQuestion
    b	.L_skip_15
    .ltorg
.L_skip_11:
    ldr	r0, =str_select_1_monster_as_a_target
    bl	AskQuestion
.L_skip_15:
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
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
.L_loop:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r4, [pc, #76]
    ldr	r3, =Duelist
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_5859
    cmp	r1, r0
    beq	.L_skip_16
    ldr	r0, =CARD_OVERPOWERING_EYE
    cmp	r1, r0
    beq	.L_skip_17
    ldr	r1, =0x00E000E0
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_080516E8
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_loop
    .hword 0x0000
    .ifdef REGION_JP
    strh	r4, [r4, #4]
    .else
    strh	r4, [r4, #48]
    .endif
    lsr	r2, r7, #1
    .ltorg
.L_skip_16:
    ldr	r3, =CanTargetFaceUpMonster+1
    add	r0, r5, #0
    movs	r1, #224
    movs	r2, #0
    bl	F_080516E8
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r3, =CanTargetOverpoweringEye+1
    add	r0, r5, #0
    movs	r1, #224
    movs	r2, #0
    bl	F_080516E8
    cmp	r0, #0
    beq	.L_loop
.L_skip_5:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
