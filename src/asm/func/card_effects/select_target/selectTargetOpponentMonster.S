.file "selectTargetOpponentMonster.S"
.thumb
SelectTargetOpponentMonster:
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r0, [r5, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldrb	r1, [r5, #0]
    movs	r4, #1
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r5, #0
    movs	r1, #1
    movs	r2, #255
    bl	F_08072D44
    add	r1, r0, #0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    cmp	r1, #255
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    add	r0, r5, #0
    bl	F_08051680
    b	.L_skip_2
    .ltorg
.L_skip_3:
    ldr	r0, =EffectContext
    movs	r2, #248
    lsl	r2, r2, #3
    add	r3, r0, r2
    ldr	r2, [r3, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r4, r0
    bl	F_08010BEC
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_2
.L_skip_7:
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
    ldr	r0, =CARD_SWARM_OF_SCARABS
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_9
    ldr	r0, =CARD_THOUSAND_EYES_RESTRICT
    cmp	r1, r0
    beq	.L_skip_10
    cmp	r1, r0
    bgt	.L_skip_11
    ldr	r0, =CARD_DREAM_CLOWN
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #25
    b	.L_skip_13
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_RELINQUISHED
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_14
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_KRYUEL
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_15
    ldr	r0, =0x0000128D
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =0x0000142E
    b	.L_skip_16
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_BLADE_RABBIT
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_17
    ldr	r0, =CARD_OLD_VINDICTIVE_MAGICIAN
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #140
    b	.L_skip_13
    .ltorg
.L_skip_18:
    ldr	r0, =0x000016BA
.L_skip_13:
    cmp	r1, r0
    beq	.L_skip_19
    b	.L_skip_14
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_GOLEM_SENTRY
    cmp	r1, r0
    beq	.L_skip_19
    cmp	r1, r0
    bgt	.L_skip_20
    sub	r0, #3
.L_skip_16:
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r0, =CARD_GUARDIAN_STATUE
    cmp	r1, r0
    bne	.L_skip_14
.L_skip_19:
    ldr	r0, =str_select_opponent_s_monster_to_return_to_t
    bl	AskQuestion
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =str_select_opponent_s_monster_to_destroy
    bl	AskQuestion
    b	.L_skip_21
    .ltorg
.L_skip_10:
    ldr	r0, =str_select_opponent_s_monster_to_absorb
    bl	AskQuestion
    b	.L_skip_21
    .ltorg
.L_skip_14:
    ldr	r0, =str_select_opponent_s_monster_as_a_target
    bl	AskQuestion
.L_skip_21:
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
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_23
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r3, #0]
    b	.L_skip_22
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_23:
    movs	r0, #240
    lsl	r0, r0, #16
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_22
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r5, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_24
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_22:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
