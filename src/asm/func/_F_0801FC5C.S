.file "_F_0801FC5C.S"
.thumb
F_0801FC5C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #44
    mov	sl, r0
    movs	r1, #128
    and	r0, r1
    asr	r0, r0, #7
    str	r0, [sp, #0]
    movs	r5, #127
    mov	r8, sl
    mov	r0, r8
    and	r0, r5
    mov	r8, r0
    ldr	r4, =PlayerDuelData
    lsl	r2, r0, #2
    add	r2, r8
    lsl	r2, r2, #4
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    ldr	r3, [sp, #0]
    add	r0, r3, #0
    mul	r0, r6
    add	r2, r2, r0
    add	r7, r2, r4
    ldrh	r0, [r7, #36]
    lsl	r0, r0, #17
    mov	ip, r0
    lsr	r0, r0, #17
    str	r0, [sp, #4]
    ldr	r0, [r7, #48]
    lsl	r0, r0, #12
    lsr	r3, r0, #24
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r9, r1
    add	r0, r3, #0
    and	r5, r0
    add	r0, r7, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r1, r1, #31
    str	r1, [sp, #8]
    lsl	r0, r0, #27
    lsr	r1, r0, #31
    add	r0, r4, #0
    add	r0, #40
    add	r2, r2, r0
    ldrh	r2, [r2, #0]
    str	r2, [sp, #12]
    add	r0, r7, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    str	r0, [sp, #16]
    add	r0, r7, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    str	r0, [sp, #20]
    movs	r2, #0
    str	r2, [sp, #24]
    movs	r3, #0
    str	r3, [sp, #28]
    mov	r0, r9
    mul	r0, r6
    add	r0, r0, r4
    sub	r6, #24
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #7
    cmp	r0, #0
    bne	.L_skip
    mov	r0, r8
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_2
    mov	r2, ip
    lsr	r0, r2, #17
    cmp	r0, #13
    beq	.L_skip
.L_skip_2:
    cmp	r5, #0
    bne	.L_skip
    ldr	r3, =UnkRam_0202787E - PlayerDuelData
    add	r0, r4, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	r9, r0
    bne	.L_skip
    cmp	r1, #0
    beq	.L_skip
    ldr	r0, [sp, #0]
    mov	r1, r8
    movs	r2, #12
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =card_number_to_id
    ldr	r5, [sp, #4]
    lsl	r1, r5, #1
    add	r0, r1, r0
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_RED_EYES_B_DRAGON
    str	r1, [sp, #32]
    cmp	r2, r0
    beq	.L_skip_3
    cmp	r2, r0
    bgt	.L_skip_4
    sub	r0, #81
    cmp	r2, r0
    beq	.L_skip_5
    b	.L_skip_6
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_TOTAL_DEFENSE_SHOGUN
    cmp	r2, r0
    beq	.L_skip_7
    ldr	r0, =CARD_METAL_REFLECT_SLIME
    cmp	r2, r0
    bne	.L_skip_6
.L_skip:
    movs	r0, #0
    b	.L_skip_8
    .ltorg
.L_skip_5:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r6, r9
    mul	r6, r0
    add	r0, r6, #0
    add	r0, r0, r4
    ldr	r1, =0x00002AF0
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    b	.L_skip_9
    .ltorg
.L_skip_3:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r0, r4
    ldr	r3, =0x00002AF0
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
.L_skip_9:
    cmp	r0, #0
    blt	.L_skip
.L_skip_6:
    ldr	r5, [sp, #8]
    cmp	r5, #0
    bne	.L_skip
.L_skip_7:
    ldr	r0, [sp, #0]
    mov	r1, r8
    movs	r2, #11
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, [sp, #0]
    mov	r1, r8
    movs	r2, #24
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, [sp, #0]
    mov	r1, r8
    movs	r2, #25
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    ldr	r2, =PlayerDuelData
    movs	r1, #127
    mov	r6, sl
    and	r1, r6
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r3, r0, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r0, r3, r0
    add	r1, r0, r2
    add	r0, r1, #0
    add	r0, #52
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r0, #0
    bne	.L_skip
    add	r0, r1, #0
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r7, #0
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    mov	r8, r3
    mov	r4, r8
.L_loop:
    mov	r0, sl
    movs	r1, #128
    and	r0, r1
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r0, r4, r0
    ldr	r1, =PlayerDuelData
    add	r1, #64
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #15
    and	r1, r0
    movs	r3, #1
    add	r0, r3, #0
    lsl	r0, r1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    add	r0, r2, #0
    movs	r5, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r2, #0
    movs	r5, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r5, r1, r0
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_12
    add	r0, r2, #0
    movs	r1, #31
    str	r3, [sp, #40]
    bl	F_0800E158
    lsl	r0, r0, #16
    ldr	r3, [sp, #40]
    cmp	r0, #0
    bne	.L_skip_12
    ldr	r1, =card_number_to_id
    ldrh	r5, [r5, #36]
    lsl	r0, r5, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_4878
    cmp	r1, r0
    beq	.L_skip_13
    cmp	r1, r0
    bgt	.L_skip_14
    sub	r0, #203
    cmp	r1, r0
    beq	.L_skip_15
    cmp	r1, r0
    bgt	.L_skip_16
    ldr	r0, =0x00001103
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    movs	r0, #148
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_15
    add	r0, #10
.L_skip_17:
    cmp	r1, r0
    beq	.L_skip_15
    b	.L_skip_12
.L_skip_14:
    ldr	r0, =CARD_ORD_5277
    cmp	r1, r0
    beq	.L_skip_15
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #170
    cmp	r1, r0
    beq	.L_skip_19
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_NIGHTMARE_WHEEL
    cmp	r1, r0
    beq	.L_skip_15
    ldr	r0, =CARD_MAGICAL_SCIENTIST
    cmp	r1, r0
    beq	.L_skip_20
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    cmp	r6, #2
    bne	.L_skip_12
    ldr	r1, [sp, #16]
    cmp	r1, #7
    beq	.L_skip_12
    b	.L_skip
.L_skip_19:
    cmp	r6, #2
    bne	.L_skip_12
    b	.L_skip
.L_skip_15:
    cmp	r6, #8
    bne	.L_skip_12
    b	.L_skip
.L_skip_20:
    cmp	r6, #16
    bne	.L_skip_12
    mov	r2, r9
    sub	r0, r3, r2
    bl	F_08010BEC
    cmp	r0, #0
    bne	.L_skip_12
    b	.L_skip
.L_skip_12:
    add	r4, #2
    add	r7, #1
    mov	r0, sl
    movs	r3, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r0, r8
    ldr	r6, =PlayerDuelData
    add	r0, r0, r6
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r7, r0
    bge	.L_skip_11
    b	.L_loop
.L_skip_11:
    movs	r7, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    movs	r0, #1
    mov	r1, r9
    sub	r2, r0, r1
.L_loop_3:
    movs	r3, #0
.L_loop_2:
    movs	r0, #11
    mul	r0, r7
    add	r0, r3, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    bne	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r0, r4, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    mov	r6, r8
    add	r5, r1, r6
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_23
    b	.L_skip_22
.L_skip_23:
    add	r0, r4, #0
    movs	r1, #31
    str	r2, [sp, #36]
    str	r3, [sp, #40]
    bl	F_0800E158
    lsl	r0, r0, #16
    ldr	r2, [sp, #36]
    ldr	r3, [sp, #40]
    cmp	r0, #0
    beq	.L_skip_24
    b	.L_skip_22
.L_skip_24:
    ldr	r1, =card_number_to_id
    ldrh	r6, [r5, #36]
    lsl	r0, r6, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #153
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_25
    cmp	r1, r0
    bgt	.L_skip_26
    sub	r0, #156
    cmp	r1, r0
    beq	.L_skip_27
    cmp	r1, r0
    bgt	.L_skip_28
    ldr	r0, =CARD_SWORDS_OF_REVEALING_LIGHT
    cmp	r1, r0
    beq	.L_skip_29
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    movs	r0, #151
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_30
    add	r0, #61
    cmp	r1, r0
    beq	.L_skip_31
    b	.L_skip_22
.L_skip_26:
    movs	r0, #160
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_32
    cmp	r1, r0
    bgt	.L_skip_33
    sub	r0, #182
    cmp	r1, r0
    beq	.L_skip_34
    b	.L_skip_22
.L_skip_33:
    ldr	r0, =CARD_GRAVITY_BIND
    cmp	r1, r0
    beq	.L_skip_35
    ldr	r0, =CARD_GORA_TURTLE
    cmp	r1, r0
    beq	.L_skip_36
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    cmp	r7, r2
    bne	.L_skip_22
    add	r0, r5, #0
    add	r0, #58
    ldrb	r0, [r0, #0]
    cmp	r0, #2
    bhi	.L_skip_22
    b	.L_skip
.L_skip_27:
    cmp	r4, sl
    beq	.L_skip_22
    b	.L_skip
.L_skip_30:
    cmp	r7, r2
    bne	.L_skip_22
    ldr	r0, [sp, #16]
    cmp	r0, #10
    bne	.L_skip_22
    b	.L_skip
.L_skip_31:
    ldr	r1, [sp, #24]
    add	r1, #1
    str	r1, [sp, #24]
    cmp	r7, r2
    bne	.L_skip_22
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r9
    mul	r0, r5
    add	r0, r8
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, r1
    bge	.L_skip_22
    b	.L_skip
    .ltorg
.L_skip_25:
    ldr	r6, [sp, #28]
    movs	r0, #250
    lsl	r0, r0, #1
    add	r6, r6, r0
    str	r6, [sp, #28]
    b	.L_skip_22
.L_skip_34:
    ldr	r0, =0x000005DB
    ldr	r1, [sp, #12]
    cmp	r1, r0
    bls	.L_skip_22
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_32:
    add	r0, r5, #0
    add	r0, #58
    ldrb	r0, [r0, #0]
    cmp	r0, #1
    bhi	.L_skip_22
    b	.L_skip
.L_skip_35:
    ldr	r5, [sp, #20]
    cmp	r5, #3
    bls	.L_skip_22
    b	.L_skip
.L_skip_36:
    ldr	r0, =0x0000076B
    ldr	r6, [sp, #12]
    cmp	r6, r0
    bls	.L_skip_22
    b	.L_skip
.L_skip_22:
    add	r3, #1
    cmp	r3, #10
    bgt	.L_skip_37
    b	.L_loop_2
.L_skip_37:
    add	r7, #1
    cmp	r7, #1
    bgt	.L_skip_38
    b	.L_loop_3
.L_skip_38:
    ldr	r0, =card_number_to_id
    ldr	r1, [sp, #32]
    add	r0, r1, r0
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ZOMBYRA_THE_DARK
    cmp	r1, r0
    beq	.L_skip_39
    add	r0, #94
    cmp	r1, r0
    beq	.L_skip_40
    b	.L_skip_41
    .ltorg
.L_skip_39:
    movs	r0, #1
    mov	r2, r9
    sub	r0, r0, r2
    bl	F_08010BEC
    cmp	r0, #0
    bne	.L_skip_41
    b	.L_skip
.L_skip_40:
    mov	r0, r9
    movs	r1, #1
    bl	F_08010D64
    cmp	r0, #1
    bgt	.L_skip_41
    b	.L_skip
.L_skip_41:
    mov	r0, sl
    movs	r1, #13
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_42
    ldr	r0, =card_number_to_id
    ldr	r3, [sp, #32]
    add	r0, r3, r0
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_TOON_SUMMONED_SKULL
    cmp	r1, r0
    bgt	.L_skip_43
    sub	r0, #2
    cmp	r1, r0
    bge	.L_skip_44
    sub	r0, #176
    cmp	r1, r0
    beq	.L_skip_45
    b	.L_skip_46
    .ltorg
.L_skip_43:
    movs	r0, #149
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_47
    cmp	r1, r0
    bgt	.L_skip_48
    sub	r0, #17
    cmp	r1, r0
    beq	.L_skip_47
    b	.L_skip_46
.L_skip_48:
    ldr	r0, =CARD_BLUE_EYES_TOON_DRAGON
    cmp	r1, r0
    bne	.L_skip_46
.L_skip_44:
    ldr	r5, [sp, #28]
    movs	r6, #250
    lsl	r6, r6, #1
    add	r5, r5, r6
    str	r5, [sp, #28]
    b	.L_skip_46
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_45:
    ldr	r0, [sp, #28]
    movs	r1, #250
    lsl	r1, r1, #2
    add	r0, r0, r1
    str	r0, [sp, #28]
    b	.L_skip_46
.L_skip_47:
    mov	r2, sl
    lsl	r3, r2, #16
    lsr	r3, r3, #16
    mov	r0, r9
    mov	r1, sl
    movs	r2, #3
    bl	F_08010FA4
    cmp	r0, #0
    bne	.L_skip_46
    b	.L_skip
.L_skip_46:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r5, [sp, #28]
    cmp	r0, r5
    bcs	.L_skip_42
    b	.L_skip
.L_skip_42:
    movs	r0, #1
.L_skip_8:
    add	sp, #44
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
