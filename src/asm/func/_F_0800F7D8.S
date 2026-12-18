.file "_F_0800F7D8.S"
.thumb
F_0800F7D8:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    add	r5, r1, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_NIGHTMARE_WHEEL
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #74
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #98
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r0, =0x00001494
.L_skip_5:
    cmp	r1, r0
    beq	.L_skip
    b	.L_skip_6
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_NEEDLE_WALL
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #5
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_DANGEROUS_MACHINE_TYPE_6
    cmp	r1, r0
    beq	.L_skip
    add	r0, #119
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #4
    b	.L_skip_9
.L_skip_8:
    movs	r0, #4
    orr	r5, r0
.L_skip_3:
    movs	r0, #32
.L_skip_9:
    orr	r5, r0
.L_skip_6:
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r0, r3, #0
    add	r0, #112
    add	r1, r1, r0
    str	r5, [r1, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
