.file "_F_08011C10.S"
.thumb
F_08011C10:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    str	r0, [sp, #8]
    add	r6, r1, #0
    add	r5, r2, #0
    cmp	r0, #255
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r7, #127
    add	r1, r0, #0
    and	r1, r7
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_3
    ldr	r3, =PlayerDuelData
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r1, #128
    ldr	r2, [sp, #8]
    and	r1, r2
    asr	r1, r1, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    sub	r2, r0, #1
    cmp	r6, #0
    beq	.L_skip_4
    ldr	r0, =token_records
    lsl	r1, r2, #4
    add	r1, r1, r0
    ldrh	r0, [r1, #12]
    str	r0, [r6, #0]
.L_skip_4:
    cmp	r5, #0
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    ldr	r0, =token_records
    lsl	r1, r2, #4
    add	r1, r1, r0
    ldrh	r0, [r1, #14]
    str	r0, [r5, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r3, =card_stats
    mov	sl, r3
    ldr	r2, =PlayerDuelData
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    str	r0, [sp, #12]
    movs	r0, #128
    ldr	r4, [sp, #8]
    and	r0, r4
    asr	r0, r0, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r3
    mov	ip, r1
    ldr	r0, [sp, #12]
    add	r0, ip
    add	r3, r0, r2
    ldrh	r0, [r3, #36]
    lsl	r4, r0, #17
    lsr	r0, r4, #15
    add	r0, sl
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_6
    cmp	r0, #22
    beq	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r1, =card_number_to_id
    lsr	r0, r4, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_METAL_REFLECT_SLIME
    cmp	r1, r0
    beq	.L_skip_10
    cmp	r1, r0
    bgt	.L_skip_11
    ldr	r0, =CARD_EMBODIMENT_OF_APOPHIS
    cmp	r1, r0
    beq	.L_skip_12
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_ORD_5935
    cmp	r1, r0
    beq	.L_skip_14
    add	r0, #218
    cmp	r1, r0
    beq	.L_skip_15
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldrh	r1, [r3, #56]
    lsl	r0, r1, #24
    lsr	r0, r0, #24
    cmp	r0, #255
    beq	.L_skip_9
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_9
    cmp	r6, #0
    beq	.L_skip_16
    movs	r0, #200
    lsl	r0, r0, #3
    str	r0, [r6, #0]
.L_skip_16:
    cmp	r5, #0
    bne	.L_skip_17
    b	.L_skip_13
.L_skip_17:
    movs	r0, #225
    lsl	r0, r0, #3
    str	r0, [r5, #0]
    b	.L_skip_13
.L_skip_10:
    ldrh	r2, [r3, #56]
    lsl	r0, r2, #24
    lsr	r0, r0, #24
    cmp	r0, #255
    beq	.L_skip_9
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_9
    cmp	r6, #0
    beq	.L_skip_18
    movs	r0, #0
    str	r0, [r6, #0]
.L_skip_18:
    cmp	r5, #0
    bne	.L_skip_19
    b	.L_skip_13
.L_skip_19:
    ldr	r0, =0x00000BB8
    str	r0, [r5, #0]
    b	.L_skip_13
    .ltorg
.L_skip_14:
    ldrh	r4, [r3, #56]
    lsl	r0, r4, #24
    lsr	r0, r0, #24
    cmp	r0, #255
    beq	.L_skip_9
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_9
    cmp	r6, #0
    beq	.L_skip_20
    movs	r0, #225
    lsl	r0, r0, #3
    str	r0, [r6, #0]
.L_skip_20:
    cmp	r5, #0
    bne	.L_skip_21
    b	.L_skip_13
.L_skip_21:
    movs	r0, #250
    lsl	r0, r0, #1
    str	r0, [r5, #0]
    b	.L_skip_13
.L_skip_15:
    ldrh	r1, [r3, #56]
    lsl	r0, r1, #24
    lsr	r0, r0, #24
    cmp	r0, #255
    beq	.L_skip_9
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_9
    cmp	r6, #0
    beq	.L_skip_22
    movs	r0, #0
    str	r0, [r6, #0]
.L_skip_22:
    cmp	r5, #0
    bne	.L_skip_23
    b	.L_skip_13
.L_skip_23:
    movs	r0, #250
    lsl	r0, r0, #3
    str	r0, [r5, #0]
    b	.L_skip_13
.L_skip_9:
    cmp	r6, #0
    beq	.L_skip_24
    movs	r0, #0
    str	r0, [r6, #0]
.L_skip_24:
    cmp	r5, #0
    bne	.L_skip_25
    b	.L_skip_2
.L_skip_25:
    movs	r0, #0
    str	r0, [r5, #0]
    b	.L_skip_2
.L_skip_8:
    cmp	r6, #0
    beq	.L_skip_26
    lsr	r0, r4, #15
    add	r0, sl
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #23
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    str	r0, [r6, #0]
.L_skip_26:
    cmp	r5, #0
    beq	.L_skip_27
    ldrh	r2, [r3, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, sl
    ldr	r1, [r0, #0]
    ldr	r0, =0x000001FF
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    str	r0, [r5, #0]
.L_skip_27:
    ldr	r2, =card_number_to_id
    ldrh	r4, [r3, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MEGAROCK_DRAGON
    cmp	r1, r0
    bne	.L_skip_28
    b	.L_skip_29
.L_skip_28:
    cmp	r1, r0
    bgt	.L_skip_30
    ldr	r0, =CARD_KARATE_MAN
    cmp	r1, r0
    beq	.L_skip_31
    ldr	r0, =CARD_LOST_GUARDIAN
    cmp	r1, r0
    beq	.L_skip_32
    b	.L_skip_13
    .ltorg
.L_skip_30:
    ldr	r0, =CARD_UFOROID_FIGHTER
    cmp	r1, r0
    bne	.L_skip_33
    b	.L_skip_34
.L_skip_33:
    cmp	r1, r0
    bgt	.L_skip_35
    sub	r0, #54
    cmp	r1, r0
    bne	.L_skip_36
    b	.L_skip_37
.L_skip_36:
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_35:
    ldr	r0, =CARD_TYRANNO_INFINITY
    cmp	r1, r0
    bne	.L_skip_38
    b	.L_skip_39
.L_skip_38:
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    cmp	r6, #0
    bne	.L_skip_40
    b	.L_skip_13
.L_skip_40:
    ldr	r1, [r3, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_41
    b	.L_skip_13
.L_skip_41:
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_42
    b	.L_skip_13
.L_skip_42:
    ldr	r0, [sp, #8]
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_43
    b	.L_skip_13
.L_skip_43:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #1
    b	.L_skip_44
.L_skip_32:
    cmp	r5, #0
    bne	.L_skip_45
    b	.L_skip_13
.L_skip_45:
    movs	r0, #0
    mov	r8, r0
    movs	r7, #0
    movs	r1, #128
    mov	ip, r1
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    ldr	r2, =PlayerDuelData
    ldr	r0, =UnkRam_02024C74 - PlayerDuelData
    add	r2, r2, r0
    mov	r9, r2
    ldr	r1, [sp, #12]
    mov	sl, r1
    ldr	r0, [r3, #48]
    lsl	r3, r0, #12
    lsr	r1, r3, #24
    mov	r0, ip
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r4
    ldr	r2, =PlayerDuelData
    b	.L_skip_46
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    lsr	r1, r3, #24
    mov	r0, ip
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r7, r1
    add	r1, r9
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #24
    mov	r0, ip
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r7, r1
    add	r1, r9
    mov	r0, ip
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r2, r2, r0
    ldr	r1, =PlayerDuelData
    add	r2, r2, r1
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    ldr	r2, =card_stats
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #6
    bne	.L_skip_47
    movs	r3, #1
    add	r8, r3
.L_skip_47:
    add	r7, #1
    ldr	r0, [sp, #8]
    mov	r1, ip
    and	r0, r1
    asr	r0, r0, #7
    mul	r0, r4
    add	r0, sl
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    ldr	r0, [r0, #48]
    lsl	r3, r0, #12
    lsr	r1, r3, #24
    mov	r0, ip
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r4
.L_skip_46:
    add	r1, r1, r2
    ldrb	r0, [r1, #31]
    lsr	r2, r0, #3
    add	r1, #32
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #5
    orr	r0, r2
    cmp	r7, r0
    blt	.L_loop
    movs	r0, #175
    lsl	r0, r0, #2
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    str	r0, [r5, #0]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    cmp	r6, #0
    beq	.L_skip_48
    movs	r0, #175
    lsl	r0, r0, #2
    ldrh	r2, [r3, #56]
    mul	r0, r2
    str	r0, [r6, #0]
.L_skip_48:
    cmp	r5, #0
    bne	.L_skip_49
    b	.L_skip_13
.L_skip_49:
    movs	r0, #175
    lsl	r0, r0, #2
    ldrh	r3, [r3, #56]
    mul	r0, r3
    str	r0, [r5, #0]
    b	.L_skip_13
.L_skip_37:
    cmp	r6, #0
    bne	.L_skip_50
    b	.L_skip_13
.L_skip_50:
    movs	r3, #0
    mov	r8, r3
    movs	r7, #0
    movs	r4, #127
    mov	sl, r4
    ldr	r1, [sp, #8]
    and	r1, r4
    movs	r5, #128
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    add	r0, ip
    ldr	r1, =PlayerDuelData
    add	r0, r0, r1
    ldr	r0, [r0, #48]
    lsl	r3, r0, #12
    ldr	r2, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r1, r2
    mov	r9, r1
    b	.L_skip_51
    .ltorg
.L_loop_2:
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r7, r1
    add	r1, r9
    mov	r0, sl
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r7, r1
    add	r1, r9
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SKULL_SERVANT
    cmp	r1, r0
    beq	.L_skip_52
    ldr	r0, =CARD_KING_OF_THE_SKULL_SERVANTS
    cmp	r1, r0
    bne	.L_skip_53
.L_skip_52:
    movs	r2, #1
    add	r8, r2
.L_skip_53:
    add	r7, #1
.L_skip_51:
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    ldr	r1, =PlayerDuelData
    add	r0, r0, r1
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r7, r0
    blt	.L_loop_2
    mov	r2, r8
    lsl	r0, r2, #5
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r8
    b	.L_skip_54
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    ldrh	r1, [r3, #56]
    lsl	r0, r1, #24
    lsr	r2, r0, #24
    lsr	r4, r1, #8
    cmp	r2, #255
    bne	.L_skip_55
    b	.L_skip_13
.L_skip_55:
    add	r0, r2, #0
    and	r0, r7
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_56
    b	.L_skip_13
.L_skip_56:
    cmp	r4, #255
    bne	.L_skip_57
    b	.L_skip_13
.L_skip_57:
    add	r0, r4, #0
    and	r0, r7
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_58
    b	.L_skip_13
.L_skip_58:
    add	r0, r2, #0
    mov	r1, sp
    movs	r2, #0
    bl	F_08011C10
    add	r1, sp, #4
    add	r0, r4, #0
    movs	r2, #0
    bl	F_08011C10
    cmp	r6, #0
    beq	.L_skip_59
    ldr	r0, [sp, #0]
    ldr	r1, [sp, #4]
    add	r0, r0, r1
    str	r0, [r6, #0]
.L_skip_59:
    cmp	r5, #0
    beq	.L_skip_13
    ldr	r0, [sp, #0]
    ldr	r1, [sp, #4]
    add	r0, r0, r1
    str	r0, [r5, #0]
    b	.L_skip_13
.L_skip_39:
    cmp	r6, #0
    beq	.L_skip_13
    movs	r3, #0
    mov	r9, r3
    movs	r7, #0
    ldr	r4, =PlayerDuelData
    mov	r8, r4
    ldr	r1, [sp, #8]
    movs	r0, #127
    and	r1, r0
    movs	r5, #128
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    mov	sl, r0
    add	r0, ip
    b	.L_skip_60
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_3:
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r7, r1
    ldr	r2, =UnkRam_02024C74
    add	r1, r1, r2
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r7, r1
    ldr	r3, =UnkRam_02024C74
    add	r1, r1, r3
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #9
    bne	.L_skip_61
    movs	r2, #1
    add	r9, r2
.L_skip_61:
    add	r7, #1
    ldr	r0, [sp, #8]
    and	r0, r5
    asr	r0, r0, #7
    mul	r0, r4
    add	r0, sl
.L_skip_60:
    add	r0, r8
    ldr	r0, [r0, #48]
    lsl	r3, r0, #12
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r8
    ldrb	r0, [r1, #31]
    lsr	r2, r0, #3
    add	r1, #32
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #5
    orr	r0, r2
    cmp	r7, r0
    blt	.L_loop_3
    mov	r1, r9
    lsl	r0, r1, #5
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r9
.L_skip_54:
    lsl	r0, r0, #3
.L_skip_44:
    str	r0, [r6, #0]
.L_skip_13:
    movs	r1, #127
    ldr	r2, [sp, #8]
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r2, r0, #4
    movs	r0, #128
    ldr	r3, [sp, #8]
    and	r0, r3
    asr	r0, r0, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r2, r0
    ldr	r4, =PlayerDuelData
    add	r0, r0, r4
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r7, #0
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #128
    mov	sl, r0
    str	r2, [sp, #16]
    mov	r9, r1
    mov	r8, r2
.L_loop_4:
    ldr	r0, [sp, #8]
    mov	r1, sl
    and	r0, r1
    asr	r0, r0, #7
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r8
    ldr	r1, =PlayerDuelData
    add	r1, #64
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #8
    movs	r0, #15
    and	r2, r0
    add	r0, r3, #0
    movs	r4, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r3, #0
    mov	r4, sl
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r4, r9
    mul	r4, r0
    add	r0, r4, #0
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r4, r1, r0
    ldr	r1, [r4, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, sl
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r5, r0, #23
    cmp	r2, #2
    bgt	.L_skip_62
    cmp	r2, #1
    blt	.L_skip_62
    add	r0, r3, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_62
    ldr	r0, =card_number_to_id
    ldrh	r4, [r4, #36]
    lsl	r1, r4, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_MEGAMORPH
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip_62
    mov	r0, r9
    mul	r0, r5
    ldr	r1, =PlayerDuelData
    add	r3, r0, r1
    movs	r0, #1
    sub	r0, r0, r5
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r2, r0, r1
    ldr	r1, [r3, #0]
    ldr	r0, [r2, #0]
    cmp	r1, r0
    bcs	.L_skip_63
    ldr	r0, [r6, #0]
    lsl	r0, r0, #1
    str	r0, [r6, #0]
.L_skip_63:
    ldr	r1, [r3, #0]
    ldr	r0, [r2, #0]
    cmp	r1, r0
    bls	.L_skip_62
    ldr	r0, [r6, #0]
    bl	F_080E22EC
    str	r0, [r6, #0]
.L_skip_62:
    movs	r3, #2
    add	r8, r3
    add	r7, #1
    ldr	r0, [sp, #8]
    mov	r4, sl
    and	r0, r4
    asr	r0, r0, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    ldr	r1, [sp, #16]
    add	r0, r1, r0
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r7, r0
    blt	.L_loop_4
.L_skip_2:
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
