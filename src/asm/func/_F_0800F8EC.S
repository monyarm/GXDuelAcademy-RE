.file "_F_0800F8EC.S"
.thumb
F_0800F8EC:
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    and	r1, r0
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r0
    asr	r1, r1, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    add	r0, r2, #0
    add	r0, #59
    ldrb	r3, [r0, #0]
    ldr	r1, =card_number_to_id
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BREAKER_THE_MAGICAL_WARRIOR
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #6
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_4
    ldr	r0, =CARD_HANNIBAL_NECROMANCER
    cmp	r1, r0
    beq	.L_skip
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x00001615
    b	.L_skip_6
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_LEGENDARY_FLAME_LORD
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #123
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #10
    b	.L_skip_6
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_TOWER_OF_BABEL
    cmp	r1, r0
    beq	.L_skip_7
    ldr	r0, =0x0000186A
.L_skip_6:
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r3, #0
    bgt	.L_skip_5
    b	.L_skip_7
.L_skip_4:
    cmp	r3, #2
    bgt	.L_skip_5
.L_skip_7:
    movs	r0, #1
    b	.L_return
.L_skip_5:
    movs	r0, #0
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
