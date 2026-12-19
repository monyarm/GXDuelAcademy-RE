.file "_F_08030834.S"
.thumb
F_08030834:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r7, r0, #0
    str	r1, [sp, #8]
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrh	r1, [r7, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    movs	r3, #127
    mov	r8, r3
    mov	r0, r8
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
    mov	sl, r2
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r6, r0, #17
    add	r0, r6, #0
    bl	F_0806162C
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    b	.L_case_2
.L_skip:
    ldr	r2, [sp, #8]
    cmp	r2, #0
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    add	r0, r6, #0
    bl	F_08030330
    add	r4, r0, #0
    ldr	r3, [sp, #8]
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_08030330
    cmp	r4, r0
    bge	.L_skip_4
    b	.L_case_2
.L_skip_4:
    add	r0, r6, #0
    bl	F_08030330
    cmp	r0, #1
    bne	.L_skip_5
    b	.L_case_2
.L_skip_5:
    add	r0, r6, #0
    bl	F_080DCED4
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_case_2
.L_skip_6:
    ldrh	r3, [r7, #0]
    lsl	r4, r3, #23
    lsr	r1, r4, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r8
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_3
    cmp	r1, #5
    bgt	.L_skip_7
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_case_2
    .ltorg
.L_skip_7:
    cmp	r1, #15
    beq	.L_skip_8
    b	.L_case_2
.L_skip_8:
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #30
    lsr	r1, r4, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r3, r3, #31
    lsr	r0, r0, #23
    cmp	r3, r0
    bne	.L_case_2
    ldr	r3, =card_stats
    lsr	r1, r4, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_case_2
    lsr	r1, r4, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #5
    bne	.L_case_2
.L_skip_3:
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldrh	r2, [r7, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    movs	r2, #0
    bl	F_08030280
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_case_2
    ldr	r0, [r7, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #17
    beq	.L_skip_9
    cmp	r0, #17
    bgt	.L_skip_10
    cmp	r0, #13
    beq	.L_case_2
    b	.L_skip_11
    .ltorg
.L_skip_10:
    cmp	r0, #18
    beq	.L_skip_12
    cmp	r0, #20
    bne	.L_skip_11
    ldr	r1, =card_number_to_id
    lsl	r0, r6, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ATTACK_AND_RECEIVE
    cmp	r1, r0
    beq	.L_skip_11
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #8
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, =CARD_SEBEK_S_BLESSING
    cmp	r1, r0
    beq	.L_skip_11
    ldr	r0, =0x000017CA
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    add	r0, r6, #0
    bl	F_0800DB44
    cmp	r0, #0
    bne	.L_skip_11
.L_case_2:
    movs	r0, #0
    b	.L_skip_15
.L_skip_12:
    ldr	r0, =card_number_to_id
    lsl	r1, r6, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_INJECTION_FAIRY_LILY
    cmp	r1, r0
    beq	.L_skip_11
    ldr	r0, =0x00001524
.L_skip_14:
    cmp	r1, r0
    bne	.L_case_2
.L_skip_11:
    ldr	r4, =PlayerDuelData
    ldrh	r5, [r7, #0]
    lsl	r2, r5, #23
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
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #15
    bhi	.L_case_2
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_4
    .word .L_case_5
    .word .L_case_2
    .word .L_case_6
.L_case_6:
    ldr	r0, [r7, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_16
    add	r0, r6, #0
    bl	F_08030330
    cmp	r0, #1
    ble	.L_case_2
.L_skip_16:
    ldr	r1, =card_stats
    lsl	r0, r6, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_case_2
    cmp	r0, #22
    bne	.L_skip_17
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    add	r1, r6, #0
    bl	F_0801112C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    b	.L_case_2
    .ltorg
.L_skip_17:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r7, #0]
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
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_THUNDER_DRAGON
    cmp	r1, r0
    bne	.L_skip_20
    b	.L_skip_19
.L_skip_20:
    cmp	r1, r0
    bgt	.L_skip_21
    movs	r0, #254
    lsl	r0, r0, #4
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    ldr	r0, =0x000017C9
.L_skip_22:
    cmp	r1, r0
    bne	.L_skip_23
    b	.L_skip_19
.L_skip_23:
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    lsl	r5, r5, #23
    lsr	r1, r5, #24
    movs	r2, #127
    mov	r8, r2
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r4, #128
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_24
    movs	r6, #1
.L_skip_24:
    cmp	r6, #0
    beq	.L_skip_25
    ldr	r0, =card_stats
    mov	sl, r0
    lsr	r1, r5, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, sl
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_25
    add	r1, r2, #0
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, sl
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #5
    beq	.L_skip_25
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_25
    cmp	r0, #4
    beq	.L_skip_25
    movs	r6, #0
.L_skip_25:
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #30
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_26
    movs	r6, #0
    ldr	r3, =card_stats
    ldr	r2, =PlayerDuelData
    mov	sl, r2
    ldrh	r0, [r7, #0]
    lsl	r4, r0, #23
    lsr	r1, r4, #24
    movs	r2, #127
    mov	r9, r2
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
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
    bne	.L_skip_26
    ldr	r0, =0x0000146F
    lsr	r2, r4, #24
    mov	r1, r9
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r4, #24
    add	r1, r5, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r3, r8
    mul	r3, r1
    add	r1, r3, #0
    add	r2, r2, r1
    add	r2, sl
    ldr	r2, [r2, #48]
    lsl	r2, r2, #12
    lsr	r2, r2, #24
    add	r1, r5, #0
    and	r1, r2
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    movs	r3, #1
    add	r2, r3, #0
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    str	r3, [sp, #4]
    movs	r1, #255
    movs	r3, #32
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_26
    movs	r3, #0
    ldrh	r0, [r7, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_27
    movs	r3, #1
.L_skip_27:
    add	r6, r3, #0
.L_skip_26:
    ldr	r3, =card_number_to_id
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrh	r1, [r7, #0]
    lsl	r4, r1, #23
    lsr	r1, r4, #24
    movs	r2, #127
    mov	ip, r2
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    mov	r8, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	sl, r2
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_PITCH_BLACK_POWER_STONE
    cmp	r1, r0
    beq	.L_skip_28
    cmp	r1, r0
    bgt	.L_skip_29
    ldr	r0, =CARD_INSPECTION
    cmp	r1, r0
    bne	.L_skip_30
    b	.L_skip_31
.L_skip_30:
    cmp	r1, r0
    bgt	.L_skip_32
    sub	r0, #116
    b	.L_skip_33
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_32:
    ldr	r0, =CARD_CATHEDRAL_OF_NOBLES
    cmp	r1, r0
    beq	.L_skip_28
    ldr	r0, =CARD_WAVE_MOTION_CANNON
    cmp	r1, r0
    bne	.L_skip_34
    b	.L_skip_35
.L_skip_34:
    b	.L_skip_36
    .ltorg
.L_skip_29:
    ldr	r0, =CARD_SENRI_EYE
    cmp	r1, r0
    beq	.L_skip_31
    cmp	r1, r0
    bgt	.L_skip_37
    sub	r0, #1
.L_skip_33:
    cmp	r1, r0
    beq	.L_skip_28
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_37:
    ldr	r0, =CARD_RECYCLE
    cmp	r1, r0
    beq	.L_skip_31
    ldr	r0, =CARD_SPARK_GUN
    cmp	r1, r0
    beq	.L_skip_28
    b	.L_skip_36
.L_skip_28:
    ldr	r0, [r7, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #4
    cmp	r0, r1
    beq	.L_skip_38
    b	.L_skip_36
.L_skip_38:
    ldr	r3, =PlayerDuelData
    mov	ip, r3
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r0, ip
    mov	sl, r0
    ldrb	r1, [r0, #0]
    lsl	r3, r1, #30
    ldrh	r2, [r7, #0]
    lsl	r4, r2, #23
    lsr	r1, r4, #24
    movs	r0, #127
    mov	r9, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, ip
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r3, r3, #31
    lsr	r0, r0, #23
    cmp	r3, r0
    bne	.L_skip_36
    lsr	r1, r4, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_08030330
    cmp	r0, #0
    beq	.L_skip_36
    cmp	r0, #1
    bne	.L_skip_39
    mov	r1, sl
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_39
    b	.L_skip_40
    .ltorg
.L_skip_31:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #0
    beq	.L_skip_41
    cmp	r0, #2
    bne	.L_skip_36
.L_skip_41:
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r2
    movs	r0, #28
    ldrb	r1, [r1, #0]
    and	r0, r1
.L_skip_40:
    cmp	r0, #4
    bne	.L_skip_36
.L_skip_39:
    movs	r6, #1
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_35:
    ldr	r0, [r7, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_36
    ldr	r0, =0x0000562E
    add	r0, r9
    ldrb	r5, [r0, #0]
    lsl	r3, r5, #30
    lsr	r1, r4, #24
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r3, r3, #31
    lsr	r0, r0, #23
    cmp	r3, r0
    bne	.L_skip_36
    lsl	r0, r5, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_42
    cmp	r0, #4
    bne	.L_skip_36
.L_skip_42:
    movs	r0, #0
    movs	r1, #0
    bl	ConditionSendToGraveyard
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_36:
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r7, #0]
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
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCE58
    cmp	r0, #0
    beq	.L_skip_43
    movs	r6, #1
.L_skip_43:
    cmp	r6, #0
    bne	.L_skip_19
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldr	r3, =card_stats
    lsl	r2, r5, #23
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
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bls	.L_skip_19
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r3, =card_number_to_id
    lsl	r2, r5, #23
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
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =0x00001775
    b	.L_skip_44
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r3, =card_number_to_id
    lsl	r2, r5, #23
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
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =0x000017C9
.L_skip_44:
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_19
    b	.L_case_2
.L_skip_19:
    add	r0, r7, #0
    ldr	r1, [sp, #8]
    bl	F_080303D8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_skip_15:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
