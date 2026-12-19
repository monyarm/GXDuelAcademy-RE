.file "_F_08074C20.S"
.thumb
F_08074C20:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #200
    mov	r8, r0
    str	r1, [sp, #184]
    movs	r0, #0
    mov	r9, r0
    mov	r0, r8
    bl	CheckPlayerCanActivateEffects
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #188]
    mov	r0, r8
    bl	F_0806DF2C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #192]
    movs	r7, #0
    ldr	r3, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r2, r0, r3
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    mov	r1, sp
    add	r1, #24
    str	r1, [sp, #196]
    cmp	r9, r0
    blt	.L_skip
    b	.L_skip_2
.L_skip:
    mov	sl, r3
    add	r6, r4, #0
    add	r5, r2, #0
.L_loop:
    mov	r0, r8
    mul	r0, r6
    add	r0, r7, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, sl
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mul	r1, r6
    add	r0, r0, r1
    add	r0, sl
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000017C2
    cmp	r1, r0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r1, r0
    bgt	.L_skip_5
    ldr	r0, =CARD_DARK_MAGICIAN_KNIGHT
    cmp	r1, r0
    bne	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    cmp	r1, r0
    bgt	.L_skip_7
    ldr	r0, =CARD_LAVA_GOLEM
    cmp	r1, r0
    bne	.L_skip_8
    b	.L_skip_4
.L_skip_8:
    cmp	r1, r0
    bgt	.L_skip_9
    ldr	r0, =0x00001117
    cmp	r1, r0
    bne	.L_skip_10
    b	.L_skip_4
.L_skip_10:
    ldr	r0, =0x000013E9
    b	.L_skip_11
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_EXODIA_NECROSS
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #2
    cmp	r1, r0
    blt	.L_skip_12
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =0x00001729
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #61
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #57
    b	.L_skip_11
    .ltorg
.L_skip_13:
    ldr	r0, =0x0000176C
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #28
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =0x00001895
    cmp	r1, r0
    bgt	.L_skip_14
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_4
    sub	r0, #185
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #21
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #14
    b	.L_skip_11
    .ltorg
.L_skip_15:
    ldr	r0, =0x00001816
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #85
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    movs	r0, #199
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_16
    sub	r0, #44
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #5
    b	.L_skip_11
.L_skip_16:
    ldr	r0, =CARD_OCEAN_DRAGON_LORD_NEO_DAEDALUS
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #44
.L_skip_11:
    cmp	r1, r0
    beq	.L_skip_4
.L_skip_12:
    ldr	r3, [sp, #192]
    cmp	r3, #0
    beq	.L_skip_17
    mov	r0, r8
    add	r1, r4, #0
    bl	F_0806E7A8
    movs	r1, #6
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_17
    mov	r0, r8
    mul	r0, r6
    add	r0, sl
    ldr	r1, =0x00002AA5
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    cmp	r0, #0
    blt	.L_skip_17
    ldr	r0, [sp, #184]
    mov	r1, r9
    add	r2, r4, #0
    movs	r3, #1
    bl	F_08074B2C
    mov	r9, r0
.L_skip_17:
    ldr	r2, [sp, #188]
    cmp	r2, #0
    beq	.L_skip_4
    mov	r0, r8
    add	r1, r4, #0
    bl	F_0806EA1C
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, [sp, #184]
    mov	r1, r9
    add	r2, r4, #0
    movs	r3, #8
    bl	F_08074B2C
    mov	r9, r0
.L_skip_4:
    add	r7, #1
    ldrb	r3, [r5, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r2, [r5, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r7, r0
    bge	.L_skip_2
    b	.L_loop
.L_skip_2:
    ldr	r3, [sp, #188]
    cmp	r3, #0
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    movs	r7, #0
    ldr	r2, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r3, r0, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r3, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r7, r0
    bge	.L_skip_20
    mov	sl, r3
.L_loop_3:
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r1
    add	r0, r7, r0
    ldr	r2, =PlayerDuelData
    ldr	r3, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r2, r3
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #36]
    lsl	r2, r0, #17
    lsr	r0, r2, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    lsr	r1, r1, #20
    add	r6, r7, #1
    cmp	r1, #22
    bne	.L_skip_21
    lsr	r0, r2, #15
    ldr	r2, =card_stats
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #6
    bne	.L_skip_21
    mov	r0, r8
    add	r1, r4, #0
    bl	F_08031070
    cmp	r0, #0
    beq	.L_skip_21
    movs	r0, #1
    add	r1, r4, #0
    add	r2, sp, #48
    bl	F_0805A5EC
    add	r5, r0, #0
    movs	r4, #0
    add	r7, sp, #48
    cmp	r4, r5
    bge	.L_skip_21
.L_loop_2:
    add	r0, r7, r4
    ldrb	r2, [r0, #0]
    ldr	r0, [sp, #184]
    mov	r1, r9
    movs	r3, #4
    bl	F_08074B2C
    mov	r9, r0
    add	r4, #1
    cmp	r4, r5
    blt	.L_loop_2
.L_skip_21:
    add	r7, r6, #0
    mov	r3, sl
    ldrb	r3, [r3, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    mov	r5, sl
    ldrb	r5, [r5, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r7, r0
    blt	.L_loop_3
.L_skip_20:
    ldr	r0, [sp, #188]
    cmp	r0, #0
    beq	.L_skip_19
    movs	r1, #0
    mov	sl, r1
    movs	r7, #0
    ldr	r2, =PlayerDuelData
    ldr	r3, =UnkRam_02024D76 - PlayerDuelData
    add	r1, r2, r3
    ldrh	r5, [r1, #0]
    lsl	r0, r5, #21
    lsr	r0, r0, #25
    cmp	r7, r0
    bge	.L_skip_19
    add	r6, r2, #0
.L_loop_4:
    ldr	r1, =0x000054AC
    add	r0, r6, r1
    add	r0, r7, r0
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r0, r1, #17
    cmp	sl, r0
    beq	.L_skip_22
    add	r1, r0, #0
    mov	sl, r1
    add	r4, sp, #56
    mov	r0, r8
    add	r1, r5, #0
    add	r2, r4, #0
    bl	BuildTargetListExec
    cmp	r0, #0
    beq	.L_skip_23
    ldr	r0, [sp, #184]
    mov	r1, r9
    add	r2, r5, #0
    movs	r3, #5
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    mov	r0, r8
    add	r1, r5, #0
    add	r2, r4, #0
    bl	BuildTargetListCondition
    cmp	r0, #0
    beq	.L_skip_22
    ldr	r0, [sp, #184]
    mov	r1, r9
    add	r2, r5, #0
    movs	r3, #6
.L_skip_24:
    bl	F_08074B2C
    mov	r9, r0
.L_skip_22:
    add	r7, #1
    ldr	r2, =UnkRam_02024D76
    ldrh	r2, [r2, #0]
    lsl	r0, r2, #21
    lsr	r0, r0, #25
    cmp	r7, r0
    blt	.L_loop_4
.L_skip_19:
    ldr	r0, [sp, #24]
    ldr	r1, =0xFFF81FFF
    and	r0, r1
    str	r0, [sp, #24]
    ldr	r0, [sp, #196]
    movs	r1, #0
    movs	r2, #1
    mov	r3, sp
    bl	F_080731B8
    mov	r8, r0
    movs	r7, #0
    cmp	r7, r8
    bge	.L_skip_25
    ldr	r3, =card_number_to_id
    mov	sl, r3
.L_loop_6:
    mov	r5, sp
    add	r3, r5, r7
    ldrb	r1, [r3, #0]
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
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_AUTONOMOUS_ACTION_UNIT
    cmp	r2, r0
    beq	.L_skip_26
    cmp	r2, r0
    bgt	.L_skip_27
    ldr	r0, =CARD_PREMATURE_BURIAL
    cmp	r2, r0
    beq	.L_skip_26
    cmp	r2, r0
    bgt	.L_skip_28
    sub	r0, #124
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    ldr	r0, =0x0000137D
    b	.L_skip_29
    .ltorg
.L_skip_27:
    ldr	r0, =CARD_RE_FUSION
    cmp	r2, r0
    bgt	.L_skip_30
    sub	r0, #1
    cmp	r2, r0
    bge	.L_skip_26
    sub	r0, #201
.L_skip_29:
    cmp	r2, r0
    beq	.L_skip_26
    add	r6, r7, #1
    b	.L_skip_31
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    ldr	r0, =CARD_HERO_SIGNAL
    add	r6, r7, #1
    cmp	r2, r0
    bne	.L_skip_31
.L_skip_26:
    ldrb	r1, [r3, #0]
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
    ldr	r1, =PlayerDuelData
    add	r2, r2, r1
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    movs	r0, #1
    movs	r2, #0
    bl	F_0805AEB0
    add	r6, r7, #1
    cmp	r0, #0
    ble	.L_skip_31
    ldr	r5, =DuelState
    add	r4, r0, #0
.L_loop_5:
    ldr	r2, [r5, #36]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    ldr	r0, [sp, #184]
    mov	r1, r9
    movs	r3, #9
    bl	F_08074B2C
    mov	r9, r0
    add	r5, #4
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop_5
.L_skip_31:
    add	r7, r6, #0
    cmp	r7, r8
    blt	.L_loop_6
.L_skip_25:
    mov	r0, r9
    add	sp, #200
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
