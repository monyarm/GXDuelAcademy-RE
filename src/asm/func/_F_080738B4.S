.file "_F_080738B4.S"
.thumb
F_080738B4:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    add	r4, r1, #0
    cmp	r4, #255
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r2, #127
    and	r2, r4
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r7, =card_stats
    ldr	r3, =PlayerDuelData
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r5, r1, r3
    ldrh	r0, [r5, #36]
    lsl	r2, r0, #17
    lsr	r0, r2, #15
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_4
    lsr	r0, r2, #15
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #2
    bne	.L_skip_4
    bl	F_08011270
    ldr	r2, =card_number_to_id
    ldrh	r5, [r5, #36]
    lsl	r1, r5, #17
    lsr	r1, r1, #16
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    cmp	r0, r1
    beq	.L_skip_2
.L_skip_4:
    ldr	r2, =card_number_to_id
    ldr	r5, =PlayerDuelData
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r4, r1, r5
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_HEAVY_STORM
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #49
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_8
    ldr	r0, =CARD_DARK_HOLE
    cmp	r1, r0
    beq	.L_skip_9
    b	.L_skip_10
    .ltorg
.L_skip_8:
    ldr	r0, =0x000012FC
    b	.L_skip_11
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_MYSTICAL_SPACE_TYPHOON
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #11
.L_skip_11:
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_PREMATURE_BURIAL
    cmp	r1, r0
    beq	.L_skip_14
    b	.L_skip_10
    .ltorg
.L_skip_9:
    movs	r0, #255
    bl	F_0807380C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #1
    sub	r0, r0, r6
    bl	F_08010BEC
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_skip_10
.L_skip_5:
    movs	r3, #5
    ldr	r2, =PlayerDuelData
    movs	r0, #1
    sub	r0, r0, r6
    movs	r1, #11
    mul	r0, r1
    add	r2, r2, r0
    ldr	r0, =0x00005615
    add	r2, r2, r0
.L_loop:
    ldrb	r0, [r2, #0]
    cmp	r0, #255
    bne	.L_skip_10
    add	r2, #1
    add	r3, #1
    cmp	r3, #10
    ble	.L_loop
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    add	r0, r6, #0
    mul	r0, r3
    add	r0, r0, r5
    ldr	r1, [r0, #0]
    ldr	r0, =0x000003E7
    cmp	r1, r0
    bls	.L_skip_2
    b	.L_skip_10
    .ltorg
.L_skip_13:
    movs	r0, #255
    bl	F_0807380C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r0, r0, r1
    ldr	r1, =0x00002AA6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    blt	.L_skip_2
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #255
    bl	F_0807380C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #17
    movs	r1, #0
    bl	F_08072ECC
    b	.L_skip_2
.L_skip_10:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
