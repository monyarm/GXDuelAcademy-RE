.file "_F_080981B4.S"
.thumb
F_080981B4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #8
    bl	F_08008CF4
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    movs	r0, #127
    add	r4, r6, #0
    and	r4, r0
    add	r0, r6, #0
    bl	F_08008C6C
    add	r5, r0, #0
    movs	r7, #0
    movs	r0, #0
    mov	r8, r0
    cmp	r5, #255
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, =DuelFieldState
    movs	r0, #32
    ldrh	r1, [r1, #4]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    cmp	r4, #15
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    add	r0, r5, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_MAGICAL_MARIONETTE
    add	r4, r3, #0
    cmp	r2, r0
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r2, r0
    bgt	.L_skip_7
    movs	r0, #160
    lsl	r0, r0, #5
    cmp	r2, r0
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    cmp	r2, r0
    bgt	.L_skip_10
    ldr	r0, =CARD_HANNIBAL_NECROMANCER
    cmp	r2, r0
    beq	.L_skip_6
    cmp	r2, r0
    bgt	.L_skip_11
    ldr	r0, =CARD_SWORDS_OF_REVEALING_LIGHT
    cmp	r2, r0
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_ORD_4877
    cmp	r2, r0
    bne	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    add	r0, #13
    b	.L_skip_17
    .ltorg
.L_skip_10:
    ldr	r0, =CARD_WAVE_MOTION_CANNON
    cmp	r2, r0
    bne	.L_skip_18
    b	.L_skip_16
.L_skip_18:
    cmp	r2, r0
    bgt	.L_skip_19
    sub	r0, #161
    cmp	r2, r0
    bne	.L_skip_20
    b	.L_skip_16
.L_skip_20:
    add	r0, #83
    b	.L_skip_17
    .ltorg
.L_skip_19:
    ldr	r0, =CARD_SKILLED_DARK_MAGICIAN
    cmp	r2, r0
    ble	.L_skip_21
    b	.L_skip_14
.L_skip_21:
    sub	r0, #1
    cmp	r2, r0
    bge	.L_skip_22
    b	.L_skip_14
.L_skip_22:
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_TOWER_OF_BABEL
    cmp	r2, r0
    beq	.L_skip_6
    cmp	r2, r0
    bgt	.L_skip_23
    sub	r0, #196
    cmp	r2, r0
    beq	.L_skip_6
    cmp	r2, r0
    bgt	.L_skip_24
    sub	r0, #3
    b	.L_skip_25
    .ltorg
.L_skip_24:
    ldr	r0, =CARD_PITCH_BLACK_POWER_STONE
    cmp	r2, r0
    beq	.L_skip_6
    add	r0, #113
.L_skip_25:
    cmp	r2, r0
    beq	.L_skip_6
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldr	r0, =CARD_BLAST_MAGICIAN
    cmp	r2, r0
    beq	.L_skip_6
    cmp	r2, r0
    bgt	.L_skip_26
    ldr	r0, =CARD_BALLOON_LIZARD
    cmp	r2, r0
    beq	.L_skip_16
    ldr	r0, =0x00001837
    b	.L_skip_17
    .ltorg
.L_skip_26:
    ldr	r0, =CARD_SPARK_GUN
    cmp	r2, r0
    beq	.L_skip_13
    add	r0, #10
.L_skip_17:
    cmp	r2, r0
    beq	.L_skip_16
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_14
    add	r0, r1, #0
    add	r0, #59
    ldrb	r0, [r0, #0]
    mov	r8, r0
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_14
    add	r1, #58
    ldrb	r0, [r1, #0]
    cmp	r0, #2
    bhi	.L_skip_14
    movs	r0, #3
    ldrb	r1, [r1, #0]
    sub	r0, r0, r1
    b	.L_skip_27
    .ltorg
.L_skip_9:
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_14
    add	r1, #58
    ldrb	r2, [r1, #0]
    cmp	r2, #1
    bhi	.L_skip_14
    movs	r0, #2
    sub	r0, r0, r2
.L_skip_27:
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    b	.L_skip_14
.L_skip_16:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_14
    add	r0, r1, #0
    add	r0, #58
    ldrb	r7, [r0, #0]
    ldr	r0, =0x000003E7
    cmp	r7, r0
    bls	.L_skip_14
    add	r7, r0, #0
.L_skip_14:
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_28
    cmp	r3, #5
    beq	.L_skip_28
    movs	r7, #0
    movs	r0, #0
    mov	r8, r0
.L_skip_28:
    cmp	r7, #0
    bne	.L_skip_29
    mov	r2, r8
    cmp	r2, #0
    beq	.L_skip_2
.L_skip_29:
    add	r0, r6, #0
    bl	F_08008ED8
    lsl	r5, r0, #16
    lsr	r0, r5, #16
    bl	F_08091E90
    lsl	r1, r0, #16
    lsr	r6, r1, #16
    lsr	r0, r0, #16
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r1, =DuelFieldState
    movs	r0, #6
    ldrb	r1, [r1, #3]
    and	r0, r1
    cmp	r0, #4
    bne	.L_skip_30
    ldr	r0, =UnkRam_02028240
    ldrb	r0, [r0, #6]
    cmp	r0, #2
    beq	.L_skip_31
    cmp	r0, #2
    bgt	.L_skip_32
    cmp	r0, #1
    beq	.L_skip_33
    b	.L_skip_30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_32:
    cmp	r0, #3
    beq	.L_skip_34
    b	.L_skip_30
.L_skip_33:
    lsr	r0, r5, #24
    cmp	r0, #2
    bhi	.L_skip_2
    b	.L_skip_30
.L_skip_31:
    lsr	r0, r5, #24
    sub	r0, #2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bhi	.L_skip_2
    add	r0, r4, #2
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    b	.L_skip_30
.L_skip_34:
    lsr	r0, r5, #24
    cmp	r0, #2
    bls	.L_skip_2
.L_skip_30:
    lsl	r0, r4, #16
    orr	r0, r6
    ldr	r2, =0x0000013B
    movs	r1, #0
    bl	F_080E2DF4
    add	r0, r4, #0
    sub	r0, #10
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r7, #0
    beq	.L_skip_35
    add	r0, r6, #0
    add	r0, #21
    add	r1, r4, #2
    lsl	r1, r1, #16
    orr	r0, r1
    movs	r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    add	r1, r7, #0
    movs	r2, #3
    movs	r3, #1
    bl	F_080993B4
    lsl	r0, r4, #16
    orr	r0, r6
    movs	r1, #129
    lsl	r1, r1, #7
    movs	r2, #248
    bl	F_080E2DF4
    add	r0, r4, #0
    sub	r0, #10
    lsl	r0, r0, #16
    lsr	r4, r0, #16
.L_skip_35:
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r6, #0
    add	r0, #21
    add	r1, r4, #2
    lsl	r1, r1, #16
    orr	r0, r1
    movs	r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    mov	r1, r8
    movs	r2, #3
    movs	r3, #1
    bl	F_080993B4
    lsl	r0, r4, #16
    orr	r0, r6
    movs	r1, #129
    lsl	r1, r1, #7
    movs	r2, #184
    bl	F_080E2DF4
.L_skip_2:
    add	sp, #8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
