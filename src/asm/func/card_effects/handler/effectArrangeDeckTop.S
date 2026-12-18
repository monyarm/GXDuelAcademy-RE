.file "effectArrangeDeckTop.S"
.thumb
EffectArrangeDeckTop:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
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
    ldr	r0, =CARD_BIG_EYE
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, =CARD_FRUITS_OF_KOZAKY_S_STUDIES
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_2
    .ltorg
.L_skip_3:
    movs	r5, #5
    b	.L_skip_5
.L_skip_4:
    movs	r5, #3
.L_skip_5:
    add	r4, r3, #0
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r0, r1, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r0, r0, r4
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, r5
    bge	.L_skip_6
    lsr	r0, r1, #31
    mul	r0, r2
    add	r0, r0, r4
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r5, r0, #25
.L_skip_6:
    ldr	r0, =EffectContext
    ldr	r4, =0x000007C6
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    cmp	r0, #126
    beq	.L_skip_7
    cmp	r0, #126
    bgt	.L_skip_8
    cmp	r0, #125
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    cmp	r0, #127
    beq	.L_skip_11
    cmp	r0, #128
    beq	.L_skip_12
    b	.L_skip_2
.L_skip_12:
    lsr	r0, r1, #31
    mul	r0, r2
    add	r0, r0, r3
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_skip_2
.L_skip_13:
    ldr	r0, =str_you_can_change_the_order_of_the_cards
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r0, #6
    movs	r1, #0
    str	r3, [sp, #0]
    bl	ClearZoneEffects
    movs	r4, #0
    ldr	r3, [sp, #0]
    cmp	r4, r5
    bge	.L_skip_15
    ldr	r0, =0x000028A4
    add	r7, r3, r0
.L_loop:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r4, #1
    cmp	r4, r5
    blt	.L_loop
.L_skip_15:
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r1, r5, #0
    add	r2, r4, #0
    movs	r3, #7
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r2, #0]
    and	r0, r4
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #126
    b	.L_skip_14
    .ltorg
.L_skip_7:
    movs	r4, #0
    ldr	r0, =SysState
    mov	ip, r0
    cmp	r4, r5
    bge	.L_skip_16
    add	r7, r2, #0
    ldr	r1, =0x000028A4
    add	r3, r3, r1
    ldr	r2, =DuelState
.L_loop_2:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r4, r1
    add	r1, r1, r3
    ldr	r0, [r2, #36]
    lsr	r0, r0, #11
    strb	r0, [r1, #0]
    add	r2, #4
    add	r4, #1
    cmp	r4, r5
    blt	.L_loop_2
.L_skip_16:
    movs	r1, #130
    lsl	r1, r1, #2
    add	r1, ip
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    bl	F_08027140
.L_loop_3:
    movs	r0, #125
    b	.L_skip_14
    .ltorg
.L_skip_10:
    ldr	r0, =UnkRam_02020630
    ldr	r4, =0x0000034D
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    bge	.L_loop_3
.L_skip_17:
    movs	r0, #10
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_14:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
