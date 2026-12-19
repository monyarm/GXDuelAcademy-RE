.file "_F_0807465C.S"
.thumb
F_0807465C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    ldr	r4, =UnkRam_02019EF0
    ldrb	r0, [r4, #2]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_4
.L_skip_3:
    strb	r0, [r4, #3]
    ldrb	r0, [r4, #2]
    add	r0, #1
    strb	r0, [r4, #2]
.L_skip:
    ldr	r5, =UnkRam_02019EF0
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    ldr	r3, =PlayerDuelData
    ldr	r4, =UnkRam_02024D74 - PlayerDuelData
    add	r2, r3, r4
    movs	r0, #63
    ldrb	r3, [r2, #0]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    ldrb	r4, [r5, #3]
    cmp	r4, r0
    bcc	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_0202757C - PlayerDuelData
    add	r0, r1, r2
    ldrb	r3, [r5, #3]
    add	r0, r3, r0
    ldrb	r0, [r0, #0]
    mov	r9, r0
    movs	r0, #127
    mov	r4, r9
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r4, r0, #17
    movs	r0, #1
    bl	F_08011120
    str	r0, [sp, #0]
    movs	r7, #0
    movs	r0, #1
    mov	r1, r9
    movs	r2, #0
    bl	F_08030280
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    ldr	r1, [sp, #0]
    cmp	r1, #0
    bge	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    ldr	r0, =card_number_to_id
    lsl	r2, r4, #1
    add	r1, r2, r0
    ldrh	r1, [r1, #0]
    ldr	r3, =CARD_MAGIC_JAMMER
    add	r5, r0, #0
    cmp	r1, r3
    beq	.L_skip_13
    cmp	r1, r3
    bgt	.L_skip_14
    ldr	r0, =CARD_ANTI_RAIGEKI
    cmp	r1, r0
    beq	.L_skip_15
    cmp	r1, r0
    bgt	.L_skip_16
    sub	r0, #2
    cmp	r1, r0
    beq	.L_skip_17
    b	.L_skip_18
    .ltorg
.L_skip_16:
    ldr	r0, =CARD_CALL_OF_THE_DARK
    cmp	r1, r0
    beq	.L_skip_19
    b	.L_skip_18
    .ltorg
.L_skip_14:
    ldr	r0, =CARD_ROYAL_DECREE
    cmp	r1, r0
    bne	.L_skip_20
    b	.L_skip_21
.L_skip_20:
    cmp	r1, r0
    bgt	.L_skip_22
    sub	r0, #3
    cmp	r1, r0
    bne	.L_skip_23
    b	.L_skip_21
.L_skip_23:
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    movs	r0, #155
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_13
    add	r0, #169
    cmp	r1, r0
    bne	.L_skip_24
    b	.L_skip_25
.L_skip_24:
    b	.L_skip_18
.L_skip_17:
    movs	r0, #0
    ldr	r1, =0x000010F6
    b	.L_skip_26
    .ltorg
.L_skip_15:
    movs	r0, #0
    ldr	r1, =0x000010F7
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    movs	r0, #0
    ldr	r1, =0x000012EA
.L_skip_26:
    bl	F_08011A08
    movs	r1, #0
    cmp	r0, #0
    ble	.L_skip_27
    movs	r1, #1
.L_skip_27:
    add	r7, r1, #0
    b	.L_skip_28
    .ltorg
.L_skip_13:
    movs	r4, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    movs	r2, #36
    add	r2, r8
    mov	sl, r2
.L_loop_2:
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r1, r4, #0
    mul	r1, r3
    mov	r5, r8
    add	r0, r1, r5
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    movs	r5, #0
    add	r6, r4, #1
    cmp	r0, #0
    beq	.L_skip_29
    ldr	r0, =card_stats
    mov	ip, r0
    mov	r2, sl
    add	r3, r1, r2
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r0, r0, r1
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    str	r0, [sp, #4]
.L_loop:
    ldr	r0, [r3, #12]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    movs	r1, #128
    and	r1, r0
    movs	r2, #127
    and	r2, r0
    ldrh	r4, [r3, #0]
    lsl	r0, r4, #17
    lsr	r0, r0, #17
    cmp	r1, #0
    bne	.L_skip_30
    cmp	r2, #5
    bne	.L_skip_30
    lsl	r0, r0, #2
    add	r0, ip
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_30
    movs	r7, #1
.L_skip_30:
    add	r3, #80
    add	r5, #1
    ldr	r1, [sp, #4]
    lsr	r0, r1, #25
    cmp	r5, r0
    blt	.L_loop
.L_skip_29:
    add	r4, r6, #0
    cmp	r4, #1
    ble	.L_loop_2
    movs	r4, #0
    ldr	r2, =PlayerDuelData
    ldrb	r2, [r2, #27]
    lsr	r1, r2, #7
    movs	r2, #63
    add	r0, r2, #0
    ldr	r3, =PlayerDuelData
    ldrb	r3, [r3, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r4, r0
    blt	.L_skip_31
    b	.L_skip_28
.L_skip_31:
    ldr	r5, =PlayerDuelData
    ldr	r0, =UnkRam_02024A74 - PlayerDuelData
    add	r0, r0, r5
    mov	r8, r0
    ldrb	r3, [r5, #27]
    lsr	r1, r3, #7
    ldr	r6, =card_stats
    add	r0, r2, #0
    ldrb	r2, [r5, #28]
    and	r0, r2
    lsl	r3, r0, #1
    orr	r3, r1
.L_loop_3:
    mov	r1, r8
    add	r0, r4, r1
    ldrb	r1, [r0, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_32
    movs	r7, #1
.L_skip_32:
    add	r4, #1
    cmp	r4, r3
    blt	.L_loop_3
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    movs	r4, #0
    ldr	r2, =PlayerDuelData
    mov	r8, r2
    movs	r3, #36
    add	r3, r8
    mov	sl, r3
.L_loop_5:
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    add	r1, r4, #0
    mul	r1, r5
    mov	r2, r8
    add	r0, r1, r2
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    movs	r5, #0
    add	r6, r4, #1
    cmp	r0, #0
    beq	.L_skip_33
    ldr	r3, =card_stats
    mov	ip, r3
    mov	r0, sl
    add	r3, r1, r0
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r0, r0, r1
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    str	r0, [sp, #4]
.L_loop_4:
    ldr	r0, [r3, #12]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    movs	r1, #128
    and	r1, r0
    movs	r2, #127
    and	r2, r0
    ldrh	r4, [r3, #0]
    lsl	r0, r4, #17
    lsr	r0, r0, #17
    cmp	r1, #0
    bne	.L_skip_34
    cmp	r2, #5
    bne	.L_skip_34
    lsl	r0, r0, #2
    add	r0, ip
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_skip_34
    movs	r7, #1
.L_skip_34:
    add	r3, #80
    add	r5, #1
    ldr	r1, [sp, #4]
    lsr	r0, r1, #25
    cmp	r5, r0
    blt	.L_loop_4
.L_skip_33:
    add	r4, r6, #0
    cmp	r4, #1
    ble	.L_loop_5
    b	.L_skip_28
    .ltorg
.L_skip_18:
    ldr	r0, =card_stats
    lsl	r1, r4, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_35
    cmp	r0, #22
    bne	.L_skip_25
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    cmp	r0, #5
    bne	.L_skip_36
    add	r1, r2, r5
    ldr	r0, =CARD_SHEEP_TOKEN
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip_36
    movs	r7, #1
.L_skip_36:
    add	r1, r2, r5
    ldr	r0, =CARD_BLACK_PENDANT
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    beq	.L_skip_35
.L_skip_28:
    cmp	r7, #0
    beq	.L_skip_25
.L_skip_35:
    movs	r1, #63
    ldr	r2, [sp, #0]
    and	r1, r2
    lsl	r1, r1, #4
    movs	r0, #148
    lsl	r0, r0, #8
    orr	r1, r0
    mov	r0, r9
    bl	F_080188AC
    movs	r0, #1
    bl	F_08061574
    mov	r2, r9
    movs	r0, #1
    movs	r1, #10
    bl	F_08059478
    movs	r0, #0
    b	.L_skip_37
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    ldr	r0, =UnkRam_02019EF0
    ldrb	r1, [r0, #3]
    add	r1, #1
    strb	r1, [r0, #3]
    add	r5, r0, #0
    ldr	r3, =PlayerDuelData
    ldr	r4, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r3, r4
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    movs	r0, #63
    ldr	r2, =UnkRam_02024D74
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    ldrb	r3, [r5, #3]
    cmp	r3, r0
    bcs	.L_skip_8
    b	.L_skip_7
.L_skip_8:
    ldr	r4, =UnkRam_02019EF0
    b	.L_skip_38
    .ltorg
.L_skip_6:
    movs	r0, #0
    movs	r1, #3
    movs	r2, #0
    bl	F_08059478
.L_skip_38:
    ldrb	r0, [r4, #2]
    add	r0, #1
    strb	r0, [r4, #2]
    movs	r0, #0
    b	.L_skip_37
.L_skip_10:
    ldrb	r0, [r5, #2]
    add	r0, #1
    strb	r0, [r5, #2]
    movs	r0, #0
    b	.L_skip_37
.L_skip_4:
    bl	F_080E5740
    add	r1, r0, #0
    cmp	r1, #0
    bge	.L_skip_39
    add	r0, r1, #3
.L_skip_39:
    asr	r0, r0, #2
    lsl	r0, r0, #2
    cmp	r1, r0
    bne	.L_skip_12
    ldr	r0, =SysState
    movs	r5, #130
    lsl	r5, r5, #2
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #26
    movs	r1, #14
    movs	r2, #0
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_skip_12:
    movs	r0, #1
.L_skip_37:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
