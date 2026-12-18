.file "_F_0801E168.S"
.thumb
F_0801E168:
    push	{r4, lr}
    ldr	r0, =UnkRam_020214E0
    ldrh	r1, [r0, #0]
    lsr	r3, r1, #15
    ldrh	r2, [r0, #2]
    ldr	r1, =CARD_ORD_5535
    add	r4, r0, #0
    cmp	r2, r1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r2, r1
    bgt	.L_skip_3
    ldr	r0, =CARD_ORD_5267
    cmp	r2, r0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r2, r0
    bgt	.L_skip_6
    sub	r0, #204
    cmp	r2, r0
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    cmp	r2, r0
    bgt	.L_skip_9
    sub	r0, #177
    cmp	r2, r0
    beq	.L_skip_10
    b	.L_skip_11
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_ORD_5222
    cmp	r2, r0
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_HINO_KAGU_TSUCHI
    cmp	r2, r0
    bne	.L_skip_14
    b	.L_skip_15
.L_skip_14:
    cmp	r2, r0
    bgt	.L_skip_16
    sub	r0, #68
    cmp	r2, r0
    bne	.L_skip_17
    b	.L_skip_18
.L_skip_17:
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r0, =CARD_ORD_5404
    cmp	r2, r0
    bne	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    add	r0, #29
    cmp	r2, r0
    bne	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_THREATENING_ROAR
    cmp	r2, r0
    bne	.L_skip_23
    b	.L_skip_24
.L_skip_23:
    cmp	r2, r0
    bgt	.L_skip_25
    ldr	r0, =CARD_FINAL_COUNTDOWN
    cmp	r2, r0
    bne	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    cmp	r2, r0
    bgt	.L_skip_28
    sub	r0, #170
    cmp	r2, r0
    bne	.L_skip_29
    b	.L_skip_30
.L_skip_29:
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    ldr	r0, =CARD_MOKEY_MOKEY_SMACKDOWN
    cmp	r2, r0
    bne	.L_skip_31
    b	.L_skip_32
.L_skip_31:
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    ldr	r0, =CARD_WINGED_KURIBOH
    cmp	r2, r0
    bne	.L_skip_33
    b	.L_skip_34
.L_skip_33:
    cmp	r2, r0
    bgt	.L_skip_35
    sub	r0, #30
    cmp	r2, r0
    bne	.L_skip_36
    b	.L_skip_37
.L_skip_36:
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_35:
    ldr	r0, =CARD_KAMINOTE_BLOW
    cmp	r2, r0
    bne	.L_skip_38
    b	.L_skip_39
.L_skip_38:
    add	r0, #49
    cmp	r2, r0
    bne	.L_skip_40
    b	.L_skip_41
.L_skip_40:
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    ldr	r3, =0x00002AEB
    add	r2, r2, r3
    movs	r1, #1
    ldrb	r0, [r4, #4]
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #3
    neg	r0, r0
    b	.L_skip_42
    .ltorg
.L_skip_8:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    sub	r0, #29
    add	r2, r2, r0
    movs	r1, #7
    ldrb	r3, [r4, #4]
    and	r1, r3
    lsl	r1, r1, #2
    movs	r0, #29
    neg	r0, r0
    b	.L_skip_42
    .ltorg
.L_skip_13:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    sub	r0, #29
    add	r2, r2, r0
    movs	r1, #1
    ldrb	r3, [r4, #4]
    and	r1, r3
    lsl	r1, r1, #5
    movs	r0, #33
    neg	r0, r0
    b	.L_skip_42
    .ltorg
.L_skip_5:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    sub	r0, #29
    add	r2, r2, r0
    movs	r1, #1
    ldrb	r3, [r4, #4]
    and	r1, r3
    lsl	r1, r1, #6
    movs	r0, #65
    neg	r0, r0
    b	.L_skip_42
    .ltorg
.L_skip_18:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r0, r1
    ldrh	r1, [r4, #4]
    ldr	r2, =0x00002AEC
    add	r0, r0, r2
    strh	r1, [r0, #0]
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    ldr	r3, =0x00002AEE
    add	r2, r2, r3
    movs	r1, #1
    ldrb	r0, [r4, #4]
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    b	.L_skip_42
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    sub	r0, #26
    add	r2, r2, r0
    movs	r1, #1
    ldrb	r3, [r4, #4]
    and	r1, r3
    lsl	r1, r1, #1
    movs	r0, #3
    neg	r0, r0
    b	.L_skip_42
    .ltorg
.L_skip_22:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    sub	r0, #26
    add	r2, r2, r0
    movs	r1, #7
    ldrb	r3, [r4, #4]
    and	r1, r3
    lsl	r1, r1, #2
    movs	r0, #29
    neg	r0, r0
    b	.L_skip_42
    .ltorg
.L_skip_2:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    sub	r0, #26
    add	r2, r2, r0
    movs	r1, #1
    ldrb	r3, [r4, #4]
    and	r1, r3
    lsl	r1, r1, #5
    movs	r0, #33
    neg	r0, r0
    b	.L_skip_42
    .ltorg
.L_skip_30:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    sub	r0, #25
    add	r2, r2, r0
    movs	r1, #1
    ldrb	r3, [r4, #4]
    and	r1, r3
    lsl	r1, r1, #3
    movs	r0, #9
    neg	r0, r0
    b	.L_skip_42
    .ltorg
.L_skip_27:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    sub	r0, #24
    add	r2, r2, r0
    movs	r1, #1
    ldrb	r3, [r4, #4]
    and	r1, r3
    lsl	r1, r1, #1
    movs	r0, #3
    neg	r0, r0
    b	.L_skip_42
    .ltorg
.L_skip_32:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    sub	r0, #24
    add	r2, r2, r0
    movs	r1, #1
    ldrb	r3, [r4, #4]
    and	r1, r3
    lsl	r1, r1, #6
    movs	r0, #65
    neg	r0, r0
    b	.L_skip_42
    .ltorg
.L_skip_24:
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r3, #0
    mul	r1, r0
    add	r1, r1, r2
    sub	r0, #24
    add	r1, r1, r0
    ldrb	r3, [r4, #4]
    lsl	r2, r3, #7
    movs	r0, #127
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_37:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    sub	r0, #23
    add	r2, r2, r0
    movs	r1, #7
    ldrb	r3, [r4, #4]
    and	r1, r3
    movs	r0, #8
    neg	r0, r0
    b	.L_skip_42
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    sub	r0, #23
    add	r2, r2, r0
    movs	r1, #1
    ldrb	r3, [r4, #4]
    and	r1, r3
    lsl	r1, r1, #3
    movs	r0, #9
    neg	r0, r0
    b	.L_skip_42
    .ltorg
.L_skip_39:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r3, #0
    mul	r2, r0
    add	r2, r2, r1
    sub	r0, #23
    add	r2, r2, r0
    movs	r1, #1
    ldrb	r3, [r4, #4]
    and	r1, r3
    lsl	r1, r1, #4
    movs	r0, #17
    neg	r0, r0
.L_skip_42:
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_skip_11
    .ltorg
.L_skip_41:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r3, r0
    add	r3, r3, r1
    sub	r0, #24
    add	r3, r3, r0
    movs	r1, #15
    ldrh	r2, [r4, #4]
    and	r1, r2
    lsl	r1, r1, #13
    ldr	r0, [r3, #0]
    ldr	r2, =0xFFFE1FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_skip_11:
    movs	r3, #145
    lsl	r3, r3, #4
    add	r1, r4, r3
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
