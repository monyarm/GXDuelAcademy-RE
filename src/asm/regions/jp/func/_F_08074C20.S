.file "_F_08074C20.S"
.thumb
.balign 4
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
    ldr	r3, .L_data_1
    ldr	r4, .L_data_2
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
    blt	.L_loc_2
    b	.L_loc_19
.L_loc_2:
    mov	sl, r3
    add	r6, r4, #0
    add	r5, r2, #0
.L_loc_3:
    mov	r0, r8
    mul	r0, r6
    add	r0, r7, r0
    ldr	r1, .L_data_3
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
    ldr	r2, .L_data_4
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    ldr	r0, .L_data_5
    cmp	r1, r0
    bne	.L_loc_4
    b	.L_loc_18
.L_loc_4:
    cmp	r1, r0
    bgt	.L_loc_11
    ldr	r0, .L_data_6
    cmp	r1, r0
    bne	.L_loc_5
    b	.L_loc_18
.L_loc_5:
    cmp	r1, r0
    bgt	.L_loc_9
    ldr	r0, .L_data_7
    cmp	r1, r0
    bne	.L_loc_6
    b	.L_loc_18
.L_loc_6:
    cmp	r1, r0
    bgt	.L_loc_8
    ldr	r0, .L_data_8
    cmp	r1, r0
    bne	.L_loc_7
    b	.L_loc_18
.L_loc_7:
    ldr	r0, .L_data_9
    b	.L_loc_15
.L_data_1:
    .word Duelist
.L_data_2:
    .word DUELIST_SIZE
.L_data_3:
    .word Duelist_hand
.L_data_4:
    .word card_number_to_id
.L_data_5:
    .word CARD_ORD_6082
.L_data_6:
    .word CARD_DARK_MAGICIAN_KNIGHT
.L_data_7:
    .word CARD_LAVA_GOLEM
.L_data_8:
    .word CARD_ORD_4375
.L_data_9:
    .word CARD_ORD_5097
.L_loc_8:
    ldr	r0, .L_data_10
    cmp	r1, r0
    bgt	.L_loc_16
    sub	r0, #2
    cmp	r1, r0
    blt	.L_loc_16
    b	.L_loc_18
    .hword 0x0000   @ pad
.L_data_10:
    .word CARD_EXODIA_NECROSS
.L_loc_9:
    ldr	r0, .L_data_11
    cmp	r1, r0
    beq	.L_loc_18
    cmp	r1, r0
    bgt	.L_loc_10
    sub	r0, #61
    cmp	r1, r0
    beq	.L_loc_18
    add	r0, #57
    b	.L_loc_15
.L_data_11:
    .word CARD_ORD_5929
.L_loc_10:
    ldr	r0, .L_data_12
    cmp	r1, r0
    beq	.L_loc_18
    add	r0, #28
    b	.L_loc_15
    .hword 0x0000   @ pad
.L_data_12:
    .word CARD_ORD_5996
.L_loc_11:
    ldr	r0, .L_data_13
    cmp	r1, r0
    bgt	.L_loc_13
    sub	r0, #1
    cmp	r1, r0
    bge	.L_loc_18
    sub	r0, #185
    cmp	r1, r0
    beq	.L_loc_18
    cmp	r1, r0
    bgt	.L_loc_12
    sub	r0, #21
    cmp	r1, r0
    beq	.L_loc_18
    add	r0, #14
    b	.L_loc_15
.L_data_13:
    .word CARD_ORD_6293
.L_loc_12:
    ldr	r0, .L_data_14
    cmp	r1, r0
    beq	.L_loc_18
    add	r0, #85
    b	.L_loc_15
    .hword 0x0000   @ pad
.L_data_14:
    .word CARD_ORD_6166
.L_loc_13:
    ldr	r0, .L_data_15
    cmp	r1, r0
    beq	.L_loc_18
    cmp	r1, r0
    bgt	.L_loc_14
    sub	r0, #5
    b	.L_loc_15
    .hword 0x0000   @ pad
.L_data_15:
    .word CARD_MASTER_MONK
.L_loc_14:
    movs	r0, #199
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_loc_18
    add	r0, #8
.L_loc_15:
    cmp	r1, r0
    beq	.L_loc_18
.L_loc_16:
    ldr	r3, [sp, #192]
    cmp	r3, #0
    beq	.L_loc_17
    mov	r0, r8
    add	r1, r4, #0
    bl	F_0806E7A8
    movs	r1, #6
    and	r1, r0
    cmp	r1, #0
    beq	.L_loc_17
    mov	r0, r8
    mul	r0, r6
    add	r0, sl
    ldr	r1, .L_data_16
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    cmp	r0, #0
    blt	.L_loc_17
    ldr	r0, [sp, #184]
    mov	r1, r9
    add	r2, r4, #0
    movs	r3, #1
    bl	F_08074B2C
    mov	r9, r0
.L_loc_17:
    ldr	r2, [sp, #188]
    cmp	r2, #0
    beq	.L_loc_18
    mov	r0, r8
    add	r1, r4, #0
    bl	F_0806EA1C
    cmp	r0, #0
    beq	.L_loc_18
    ldr	r0, [sp, #184]
    mov	r1, r9
    add	r2, r4, #0
    movs	r3, #8
    bl	F_08074B2C
    mov	r9, r0
.L_loc_18:
    add	r7, #1
    ldrb	r3, [r5, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r2, [r5, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r7, r0
    bge	.L_loc_19
    b	.L_loc_3
.L_loc_19:
    ldr	r3, [sp, #188]
    cmp	r3, #0
    bne	.L_loc_20
    b	.L_loc_29
.L_loc_20:
    movs	r7, #0
    ldr	r2, .L_data_17
    ldr	r4, .L_data_18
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
    bge	.L_loc_24
    mov	sl, r3
.L_loc_21:
    ldr	r1, .L_data_18
    mov	r0, r8
    mul	r0, r1
    add	r0, r7, r0
    ldr	r2, .L_data_17
    ldr	r3, .L_data_19
    add	r1, r2, r3
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    ldr	r5, .L_data_18
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #36]
    lsl	r2, r0, #17
    lsr	r0, r2, #15
    ldr	r1, .L_data_20
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    lsr	r1, r1, #20
    add	r6, r7, #1
    cmp	r1, #22
    bne	.L_loc_23
    lsr	r0, r2, #15
    ldr	r2, .L_data_20
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #6
    bne	.L_loc_23
    mov	r0, r8
    add	r1, r4, #0
    bl	F_08031070
    cmp	r0, #0
    beq	.L_loc_23
    movs	r0, #1
    add	r1, r4, #0
    add	r2, sp, #48
    bl	F_0805A5EC
    add	r5, r0, #0
    movs	r4, #0
    add	r7, sp, #48
    cmp	r4, r5
    bge	.L_loc_23
.L_loc_22:
    add	r0, r7, r4
    ldrb	r2, [r0, #0]
    ldr	r0, [sp, #184]
    mov	r1, r9
    movs	r3, #4
    bl	F_08074B2C
    mov	r9, r0
    add	r4, #1
    cmp	r4, r5
    blt	.L_loc_22
.L_loc_23:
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
    blt	.L_loc_21
.L_loc_24:
    ldr	r0, [sp, #188]
    cmp	r0, #0
    beq	.L_loc_29
    movs	r1, #0
    mov	sl, r1
    movs	r7, #0
    ldr	r2, .L_data_17
    ldr	r3, .L_data_21
    add	r1, r2, r3
    ldrh	r5, [r1, #0]
    lsl	r0, r5, #21
    lsr	r0, r0, #25
    cmp	r7, r0
    bge	.L_loc_29
    add	r6, r2, #0
.L_loc_25:
    ldr	r1, .L_data_22
    add	r0, r6, r1
    add	r0, r7, r0
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, .L_data_18
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r0, r1, #17
    cmp	sl, r0
    beq	.L_loc_28
    add	r1, r0, #0
    mov	sl, r1
    add	r4, sp, #56
    mov	r0, r8
    add	r1, r5, #0
    add	r2, r4, #0
    bl	BuildTargetListExec
    cmp	r0, #0
    beq	.L_loc_26
    ldr	r0, [sp, #184]
    mov	r1, r9
    add	r2, r5, #0
    movs	r3, #5
    b	.L_loc_27
    .hword 0x0000
.L_data_16:
    .word Duelist_unk_2AA5_0
.L_data_17:
    .word Duelist
.L_data_18:
    .word DUELIST_SIZE
.L_data_19:
    .word Duelist_hand
.L_data_20:
    .word card_stats
.L_data_21:
    .word 0x00002B26
.L_data_22:
    .word 0x000054AC
.L_loc_26:
    mov	r0, r8
    add	r1, r5, #0
    add	r2, r4, #0
    bl	BuildTargetListCondition
    cmp	r0, #0
    beq	.L_loc_28
    ldr	r0, [sp, #184]
    mov	r1, r9
    add	r2, r5, #0
    movs	r3, #6
.L_loc_27:
    bl	F_08074B2C
    mov	r9, r0
.L_loc_28:
    add	r7, #1
    ldr	r2, .L_data_23
    ldrh	r2, [r2, #0]
    lsl	r0, r2, #21
    lsr	r0, r0, #25
    cmp	r7, r0
    blt	.L_loc_25
.L_loc_29:
    ldr	r0, [sp, #24]
    ldr	r1, .L_data_24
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
    bge	.L_loc_38
    ldr	r3, .L_data_25
    mov	sl, r3
.L_loc_30:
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
    ldr	r1, .L_data_26
    mul	r0, r1
    add	r2, r2, r0
    ldr	r0, .L_data_27
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r2, [r0, #0]
    ldr	r0, .L_data_28
    cmp	r2, r0
    beq	.L_loc_35
    cmp	r2, r0
    bgt	.L_loc_32
    ldr	r0, .L_data_29
    cmp	r2, r0
    beq	.L_loc_35
    cmp	r2, r0
    bgt	.L_loc_31
    sub	r0, #124
    b	.L_loc_33
    .hword 0x0000
.L_data_23:
    .word UnkRam_02024D76
.L_data_24:
    .word 0xFFF81FFF
.L_data_25:
    .word card_number_to_id
.L_data_26:
    .word DUELIST_SIZE
.L_data_27:
    .word Duelist
.L_data_28:
    .word CARD_AUTONOMOUS_ACTION_UNIT
.L_data_29:
    .word CARD_PREMATURE_BURIAL
.L_loc_31:
    ldr	r0, .L_data_30
    b	.L_loc_33
.L_data_30:
    .word CARD_CALL_OF_THE_HAUNTED
.L_loc_32:
    ldr	r0, .L_data_31
    cmp	r2, r0
    bgt	.L_loc_34
    sub	r0, #1
    cmp	r2, r0
    bge	.L_loc_35
    sub	r0, #201
.L_loc_33:
    cmp	r2, r0
    beq	.L_loc_35
    add	r6, r7, #1
    b	.L_loc_37
    .hword 0x0000   @ pad
.L_data_31:
    .word CARD_RE_FUSION
.L_loc_34:
    ldr	r0, .L_data_32
    add	r6, r7, #1
    cmp	r2, r0
    bne	.L_loc_37
.L_loc_35:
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
    ldr	r1, .L_data_33
    mul	r0, r1
    add	r2, r2, r0
    ldr	r1, .L_data_34
    add	r2, r2, r1
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r2, .L_data_35
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    movs	r0, #1
    movs	r2, #0
    bl	CountEffectCandidates
    add	r6, r7, #1
    cmp	r0, #0
    ble	.L_loc_37
    ldr	r5, .L_data_36
    add	r4, r0, #0
.L_loc_36:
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
    bne	.L_loc_36
.L_loc_37:
    add	r7, r6, #0
    cmp	r7, r8
    blt	.L_loc_30
.L_loc_38:
    mov	r0, r9
    add	sp, #200
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
.L_data_32:
    .word CARD_HERO_SIGNAL
.L_data_33:
    .word DUELIST_SIZE
.L_data_34:
    .word Duelist
.L_data_35:
    .word card_number_to_id
.L_data_36:
    .word DuelState
