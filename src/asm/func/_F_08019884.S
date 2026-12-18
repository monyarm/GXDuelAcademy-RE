.file "_F_08019884.S"
.thumb
F_08019884:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    bl	CleanupCardActions
    ldr	r4, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r4
    add	r1, #62
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    movs	r1, #0
    mov	r9, r1
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    mov	r0, r9
    lsl	r2, r0, #1
    movs	r1, #127
    and	r1, r6
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    add	r2, r2, r0
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    mul	r0, r3
    add	r2, r2, r0
    add	r0, r4, #0
    add	r0, #64
    add	r2, r2, r0
    ldrb	r5, [r2, #0]
    ldrh	r2, [r2, #0]
    lsr	r1, r2, #8
    movs	r0, #15
    and	r1, r0
    movs	r0, #0
    mov	sl, r0
    str	r0, [sp, #0]
    sub	r0, r1, #1
    cmp	r0, #7
    bls	.L_skip_3
    b	.L_case_5
.L_skip_3:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_2
    .word .L_case_5
    .word .L_case_2
.L_case:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_AUTONOMOUS_ACTION_UNIT
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_5
    ldr	r0, =CARD_SNATCH_STEAL
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #68
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_case_2
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_BIG_BANG_SHOT
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bge	.L_skip_6
    b	.L_case_2
.L_skip_6:
    ldr	r0, =CARD_RE_FUSION
    cmp	r1, r0
    ble	.L_skip_7
    b	.L_case_2
.L_skip_7:
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_4
    b	.L_case_2
.L_skip_4:
    add	r0, r5, #0
    bl	F_0800EAC4
    add	r0, r5, #0
    add	r1, r6, #0
    bl	F_0801985C
    b	.L_case_2
    .ltorg
.L_case_3:
    movs	r7, #127
    add	r3, r6, #0
    and	r3, r7
    add	r0, r3, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_8
    ldr	r2, =card_number_to_id
    ldr	r1, =PlayerDuelData
    mov	ip, r1
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r6, #0
    and	r0, r3
    asr	r0, r0, #7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldr	r1, =CARD_GRADIUS
    mov	r8, r2
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_9
    add	r0, r5, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =CARD_GRADIUS_OPTION
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_9
    movs	r0, #1
    mov	sl, r0
.L_skip_9:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r2, [r0, #0]
    movs	r0, #148
    lsl	r0, r0, #5
    cmp	r2, r0
    beq	.L_skip_10
    cmp	r2, r0
    bgt	.L_skip_11
    ldr	r0, =CARD_SPELLBINDING_CIRCLE
    cmp	r2, r0
    beq	.L_skip_10
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_ORD_4746
    cmp	r2, r0
    beq	.L_skip_10
    ldr	r0, =CARD_NIGHTMARE_WHEEL
    cmp	r2, r0
    bne	.L_skip_8
.L_skip_10:
    movs	r1, #1
    str	r1, [sp, #0]
.L_skip_8:
    mov	r0, sl
    cmp	r0, #0
    bne	.L_case_2
    ldr	r1, [sp, #0]
    cmp	r1, #0
    bne	.L_case_5
    add	r0, r5, #0
    add	r1, r6, #0
    bl	F_0801985C
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SNAKE_FANG
    cmp	r1, r0
    beq	.L_skip_12
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #62
    cmp	r1, r0
    bgt	.L_skip_14
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_12
    sub	r0, #33
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r0, =0x0000132A
.L_skip_15:
    cmp	r1, r0
    bgt	.L_case_5
    sub	r0, #1
    cmp	r1, r0
    blt	.L_case_5
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, =CARD_DEAL_OF_PHANTOM
    cmp	r1, r0
    beq	.L_skip_12
    cmp	r1, r0
    bgt	.L_skip_16
    sub	r0, #164
    cmp	r1, r0
    beq	.L_skip_12
    add	r0, #27
    b	.L_skip_17
    .ltorg
.L_skip_16:
    ldr	r0, =CARD_THE_BIG_MARCH_OF_ANIMALS
    cmp	r1, r0
    beq	.L_skip_12
    cmp	r1, r0
    bgt	.L_skip_18
    ldr	r0, =0x000015A6
.L_skip_17:
    cmp	r1, r0
    beq	.L_skip_12
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_RISING_ENERGY
    cmp	r1, r0
    bne	.L_case_5
.L_skip_12:
    add	r0, r5, #0
    add	r1, r6, #0
    bl	F_08019870
.L_case_5:
    mov	r0, sl
    cmp	r0, #0
    beq	.L_skip_19
.L_case_2:
    ldr	r4, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    movs	r1, #128
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r3, r3, r0
    add	r3, r3, r4
    ldr	r0, [r3, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    lsl	r2, r6, #16
    lsr	r2, r2, #16
    add	r0, r5, #0
    bl	SendCardToGraveyard
.L_skip_19:
    movs	r1, #1
    add	r9, r1
    ldr	r4, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r4
    add	r1, #62
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r9, r0
    bge	.L_skip_2
    b	.L_skip
.L_skip_2:
    bl	ProcessCardActions
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
