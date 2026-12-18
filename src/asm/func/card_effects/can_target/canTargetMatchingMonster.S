.file "canTargetMatchingMonster.S"
.thumb
CanTargetMatchingMonster:
    push	{r4, r5, r6, r7, lr}
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    ldr	r4, =PlayerDuelData
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r7, r0, #17
    add	r0, r6, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r2, r0, #27
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    mov	ip, r4
    cmp	r3, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r1, =card_number_to_id
    lsl	r0, r7, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BREATH_OF_LIGHT
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #7
    cmp	r1, r0
    beq	.L_skip_6
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #3
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_skip_2
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_ACID_RAIN
    cmp	r1, r0
    beq	.L_skip_9
    add	r0, #2
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_LAST_DAY_OF_WITCH
    cmp	r1, r0
    beq	.L_skip_11
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #198
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_EXILE_OF_THE_WICKED
    cmp	r1, r0
    beq	.L_skip_14
    ldr	r0, =CARD_REALLY_ETERNAL_REST
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    cmp	r2, #15
    bne	.L_skip_2
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip_6:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    lsl	r4, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r5, r0, #0
    mul	r5, r2
    add	r0, r4, r5
    add	r0, r0, r3
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #28
    movs	r3, #0
    cmp	r2, #0
    beq	.L_skip_2
.L_loop_2:
    add	r0, r4, r5
    mov	r1, ip
    add	r1, #64
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #15
    and	r1, r0
    cmp	r1, #2
    bgt	.L_skip_15
    cmp	r1, #1
    bge	.L_loop
.L_skip_15:
    add	r4, #2
    add	r3, #1
    lsr	r0, r2, #28
    cmp	r3, r0
    blt	.L_loop_2
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    cmp	r2, #7
    bne	.L_skip_2
    b	.L_loop
.L_skip_10:
    cmp	r2, #10
    bne	.L_skip_2
    b	.L_loop
.L_skip_4:
    cmp	r2, #6
    bne	.L_skip_2
    b	.L_loop
.L_skip_13:
    cmp	r2, #8
    bne	.L_skip_2
    b	.L_loop
.L_skip_11:
    cmp	r2, #18
    bne	.L_skip_2
    b	.L_loop
.L_skip_14:
    cmp	r2, #3
    beq	.L_loop
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
