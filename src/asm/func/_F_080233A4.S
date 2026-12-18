.file "_F_080233A4.S"
.thumb
F_080233A4:
    push	{r4, lr}
    add	r2, r0, #0
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r2, [r2, #0]
    lsl	r2, r2, #23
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
    ldr	r0, =CARD_ORD_5269
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =CARD_ROYAL_DECREE
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #11
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #2
    cmp	r1, r0
    bge	.L_skip_2
    sub	r0, #95
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #46
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =0x000012FF
    b	.L_skip_8
    .ltorg
.L_skip_5:
    movs	r0, #155
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #85
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #17
    b	.L_skip_7
.L_skip_9:
    ldr	r0, =CARD_MARYOKUTAI
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    blt	.L_skip_10
    add	r0, #3
    b	.L_skip_8
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_ANTI_SPELL
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_11
    sub	r0, #90
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #153
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #102
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_DARK_PALADIN
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #12
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, =0x0000162A
    b	.L_skip_7
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_A_TEAM_TRAP_DISPOSAL_UNIT
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_14
    ldr	r0, =CARD_TRAP_JAMMER
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #74
.L_skip_7:
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_10
    .ltorg
.L_skip_14:
    ldr	r0, =CARD_DIVINE_WRATH
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    blt	.L_skip_10
    add	r0, #149
.L_skip_8:
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_10
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
