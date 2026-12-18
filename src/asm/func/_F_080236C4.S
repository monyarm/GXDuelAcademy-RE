.file "_F_080236C4.S"
.thumb
F_080236C4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    movs	r0, #1
    mov	sl, r0
    movs	r0, #30
    ldrb	r1, [r6, #1]
    and	r0, r1
    cmp	r0, #8
    bne	.L_skip
    ldr	r3, =card_stats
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
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_skip_2
.L_skip:
    ldrh	r4, [r6, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    movs	r3, #127
    add	r0, r3, #0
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
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    add	r7, r4, #0
    cmp	r3, #5
    beq	.L_skip_3
    cmp	r3, #5
    bgt	.L_skip_4
    cmp	r3, #0
    beq	.L_skip_3
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r3, #10
    bne	.L_skip_2
.L_skip_3:
    ldr	r1, =card_stats
    mov	r8, r1
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r8
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bls	.L_skip_2
    lsr	r0, r3, #24
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r1, r2, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r8
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    add	r7, r3, #0
    cmp	r0, #4
    bgt	.L_skip_6
    cmp	r0, #2
    blt	.L_skip_6
    ldrb	r1, [r6, #2]
    lsl	r0, r1, #27
    lsr	r0, r0, #31
    mov	sl, r0
    ldr	r4, =card_number_to_id
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    lsl	r5, r7, #23
    lsr	r1, r5, #24
    movs	r2, #127
    mov	ip, r2
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r0, #128
    mov	r9, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_5098
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_9
    ldr	r0, =CARD_SWORDS_OF_REVEALING_LIGHT
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_10
    ldr	r0, =0x00000FEE
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r0, =0x00001238
    b	.L_skip_11
    .ltorg
.L_skip_9:
    ldr	r0, =0x0000149B
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #155
.L_skip_11:
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_RED_GADGET_STRONGHOLD
    cmp	r1, r0
    bne	.L_skip_7
    lsr	r1, r5, #24
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, ip
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
.L_skip_8:
    ldrb	r1, [r6, #2]
    lsl	r0, r1, #27
    lsr	r0, r0, #31
    mov	sl, r0
.L_skip_7:
    lsl	r2, r7, #23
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
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r3, [r0, #0]
    ldr	r0, =CARD_AUTONOMOUS_ACTION_UNIT
    cmp	r3, r0
    beq	.L_skip_13
    cmp	r3, r0
    bgt	.L_skip_14
    ldr	r0, =CARD_PREMATURE_BURIAL
    cmp	r3, r0
    beq	.L_skip_13
    b	.L_skip_15
    .ltorg
.L_skip_14:
    ldr	r0, =CARD_RE_FUSION
    cmp	r3, r0
    bgt	.L_skip_15
    sub	r0, #1
    cmp	r3, r0
    blt	.L_skip_15
.L_skip_13:
    movs	r0, #8
    ldrb	r6, [r6, #2]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_16
    lsl	r0, r7, #23
    lsr	r0, r0, #24
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_15
.L_skip_16:
    movs	r0, #1
    mov	sl, r0
.L_skip_15:
    mov	r0, sl
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
