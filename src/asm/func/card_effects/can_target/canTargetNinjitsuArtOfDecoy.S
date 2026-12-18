.file "canTargetNinjitsuArtOfDecoy.S"
.thumb
CanTargetNinjitsuArtOfDecoy:
    push	{r4, r5, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r5, =PlayerDuelData
    movs	r2, #127
    and	r2, r1
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    movs	r4, #128
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r3, r3, r1
    add	r3, r3, r5
    ldr	r1, [r3, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #7
    and	r0, r4
    cmp	r1, r0
    bne	.L_skip
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r0, =card_number_to_id
    ldrh	r3, [r3, #36]
    lsl	r1, r3, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldrh	r3, [r1, #0]
    ldr	r0, =0x000016B9
    cmp	r3, r0
    bgt	.L_skip_2
    sub	r0, #1
    cmp	r3, r0
    bge	.L_skip_3
    ldr	r0, =0x0000117B
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_NINJA_GRANDMASTER_SASUKE
    cmp	r3, r0
    beq	.L_skip_3
    cmp	r3, r0
    bgt	.L_skip_5
    sub	r0, #139
.L_skip_4:
    cmp	r3, r0
    beq	.L_skip_3
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_WHITE_NINJA
    cmp	r3, r0
    bne	.L_skip
.L_skip_3:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
