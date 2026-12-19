.file "_F_0802F9C4.S"
.thumb
F_0802F9C4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #124
    movs	r0, #0
    str	r0, [sp, #76]
    movs	r1, #0
    str	r1, [sp, #84]
    movs	r2, #0
    str	r2, [sp, #88]
    movs	r3, #0
    str	r3, [sp, #92]
    movs	r6, #0
    str	r6, [sp, #96]
    movs	r7, #1
    neg	r7, r7
    str	r7, [sp, #100]
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r3, =0x000007CC
    add	r0, r0, r3
    ldrb	r1, [r0, #0]
    movs	r0, #254
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    lsr	r0, r1, #1
    cmp	r0, #9
    bhi	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    movs	r6, #0
    mov	sl, r6
    mov	r7, sp
    add	r7, #72
    str	r7, [sp, #108]
.L_loop_2:
    movs	r0, #0
    mov	r9, r0
    movs	r1, #1
    add	r1, sl
    mov	r8, r1
    ldr	r5, [sp, #76]
    add	r5, sp
.L_loop:
    movs	r0, #11
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r9
    ldr	r3, =PlayerDuelData
    ldr	r6, =TargetSelect - PlayerDuelData
    add	r1, r3, r6
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    movs	r2, #127
    add	r1, r4, #0
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_6
    b	.L_skip_5
.L_skip_6:
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r7, #128
    str	r7, [sp, #120]
    lsr	r1, r4, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r0, r0, r1
    ldr	r1, =PlayerDuelData
    add	r6, r0, r1
    add	r0, r6, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_7
    b	.L_skip_5
.L_skip_7:
    ldr	r1, =card_number_to_id
    ldrh	r7, [r6, #36]
    lsl	r0, r7, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #155
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #202
    cmp	r1, r0
    beq	.L_skip_10
    add	r0, #108
    cmp	r1, r0
    beq	.L_skip_11
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_ORD_5269
    cmp	r1, r0
    beq	.L_skip_8
    ldr	r0, =CARD_SPELL_CANCELLER
    cmp	r1, r0
    beq	.L_skip_12
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r0, [r6, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r2, #0
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_5
    movs	r0, #1
    str	r0, [sp, #92]
    b	.L_skip_13
.L_skip_11:
    add	r0, r4, #0
    movs	r1, #32
    str	r2, [sp, #112]
    str	r3, [sp, #116]
    bl	F_0800E158
    lsl	r0, r0, #16
    ldr	r2, [sp, #112]
    ldr	r3, [sp, #116]
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r7, [sp, #96]
    cmp	r7, #0
    bne	.L_skip_14
    str	r4, [sp, #100]
    movs	r0, #1
    str	r0, [sp, #96]
    b	.L_skip_13
.L_skip_14:
    ldr	r0, [sp, #100]
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r2, [sp, #120]
    ldr	r7, [sp, #100]
    and	r2, r7
    asr	r0, r2, #7
    mul	r0, r3
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrh	r6, [r6, #38]
    ldrh	r1, [r1, #38]
    cmp	r6, r1
    bls	.L_skip_13
    str	r4, [sp, #100]
.L_skip_13:
    strb	r4, [r5, #0]
    add	r5, #1
    ldr	r1, [sp, #76]
    add	r1, #1
    str	r1, [sp, #76]
    b	.L_skip_5
    .ltorg
.L_skip_8:
    add	r0, r4, #0
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    strb	r4, [r5, #0]
    add	r5, #1
    ldr	r2, [sp, #76]
    add	r2, #1
    str	r2, [sp, #76]
    b	.L_skip_5
.L_skip_12:
    ldr	r0, [r6, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r2, #0
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_5
    strb	r4, [r5, #0]
    add	r5, #1
    ldr	r3, [sp, #76]
    add	r3, #1
    str	r3, [sp, #76]
.L_skip_5:
    movs	r6, #1
    add	r9, r6
    mov	r7, r9
    cmp	r7, #9
    bgt	.L_skip_15
    b	.L_loop
.L_skip_15:
    mov	sl, r8
    mov	r0, sl
    cmp	r0, #1
    bgt	.L_skip_16
    b	.L_loop_2
.L_skip_16:
    ldr	r1, [sp, #76]
    sub	r1, #1
    str	r1, [sp, #104]
.L_loop_4:
    movs	r2, #0
    str	r2, [sp, #80]
    mov	sl, r2
    ldr	r3, [sp, #104]
    cmp	sl, r3
    bge	.L_skip_17
    ldr	r6, =PlayerDuelData
    mov	r8, r6
    movs	r7, #127
    mov	ip, r7
    movs	r0, #128
    mov	r9, r0
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
.L_loop_3:
    mov	r6, sp
    add	r6, sl
    ldrb	r1, [r6, #0]
    mov	r0, ip
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    mov	r0, r9
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r7
    add	r2, r2, r0
    add	r2, r8
    mov	r5, sl
    add	r5, #1
    mov	r1, sp
    add	r4, r1, r5
    ldrb	r3, [r4, #0]
    mov	r0, ip
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r9
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    ldrh	r2, [r2, #38]
    ldrh	r1, [r1, #38]
    cmp	r2, r1
    bls	.L_skip_18
    ldrb	r0, [r6, #0]
    strb	r3, [r6, #0]
    strb	r0, [r4, #0]
    movs	r2, #1
    str	r2, [sp, #80]
.L_skip_18:
    mov	sl, r5
    ldr	r3, [sp, #104]
    cmp	sl, r3
    blt	.L_loop_3
.L_skip_17:
    ldr	r6, [sp, #80]
    cmp	r6, #0
    bne	.L_loop_4
    ldr	r7, [sp, #92]
    cmp	r7, #0
    beq	.L_skip_19
    movs	r0, #0
    mov	sl, r0
    ldr	r1, [sp, #76]
    cmp	sl, r1
    blt	.L_skip_20
    b	.L_skip_21
.L_skip_20:
    ldr	r5, =card_stats
    ldr	r4, =PlayerDuelData
.L_loop_6:
    mov	r3, sp
    add	r3, sl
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
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_skip_22
    mov	r9, sl
    ldr	r2, [sp, #76]
    sub	r2, #1
    ldr	r6, [sp, #76]
    cmp	sl, r6
    bge	.L_skip_23
    add	r1, r3, #0
.L_loop_5:
    ldrb	r0, [r1, #1]
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r7, #1
    add	r9, r7
    ldr	r0, [sp, #76]
    cmp	r9, r0
    blt	.L_loop_5
.L_skip_23:
    str	r2, [sp, #76]
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    movs	r1, #1
    add	sl, r1
.L_skip_24:
    ldr	r2, [sp, #76]
    cmp	sl, r2
    blt	.L_loop_6
    b	.L_skip_21
.L_skip_19:
    ldr	r3, [sp, #96]
    cmp	r3, #0
    beq	.L_skip_21
    movs	r6, #0
    mov	sl, r6
    ldr	r7, [sp, #76]
    cmp	sl, r7
    bge	.L_skip_21
    ldr	r5, =card_stats
    ldr	r4, =PlayerDuelData
.L_loop_8:
    mov	r3, sp
    add	r3, sl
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
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_skip_25
    ldr	r0, [sp, #100]
    ldrb	r1, [r3, #0]
    cmp	r0, r1
    beq	.L_skip_25
    mov	r9, sl
    ldr	r2, [sp, #76]
    sub	r2, #1
    ldr	r6, [sp, #76]
    cmp	sl, r6
    bge	.L_skip_26
    add	r1, r3, #0
.L_loop_7:
    ldrb	r0, [r1, #1]
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r7, #1
    add	r9, r7
    ldr	r0, [sp, #76]
    cmp	r9, r0
    blt	.L_loop_7
.L_skip_26:
    str	r2, [sp, #76]
    b	.L_skip_27
    .ltorg
.L_skip_25:
    movs	r1, #1
    add	sl, r1
.L_skip_27:
    ldr	r2, [sp, #76]
    cmp	sl, r2
    blt	.L_loop_8
.L_skip_21:
    movs	r3, #0
    mov	sl, r3
    ldr	r6, [sp, #76]
    cmp	sl, r6
    bge	.L_skip_28
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    movs	r3, #155
    lsl	r3, r3, #5
.L_loop_9:
    mov	r0, sp
    add	r0, sl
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
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    cmp	r1, r3
    beq	.L_skip_29
    cmp	r1, r3
    bgt	.L_skip_30
    ldr	r0, =CARD_JINZO
    cmp	r1, r0
    beq	.L_skip_31
    add	r0, #108
    cmp	r1, r0
    beq	.L_skip_31
    b	.L_skip_32
    .ltorg
.L_skip_30:
    ldr	r0, =CARD_ORD_5269
    cmp	r1, r0
    beq	.L_skip_33
    ldr	r0, =CARD_SPELL_CANCELLER
    cmp	r1, r0
    beq	.L_skip_29
    b	.L_skip_32
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    movs	r0, #2
    ldr	r7, [sp, #84]
    orr	r7, r0
    str	r7, [sp, #84]
    b	.L_skip_32
.L_skip_29:
    movs	r0, #1
    ldr	r1, [sp, #84]
    orr	r1, r0
    str	r1, [sp, #84]
    b	.L_skip_32
.L_skip_33:
    movs	r0, #4
    ldr	r2, [sp, #84]
    orr	r2, r0
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    str	r0, [sp, #84]
.L_skip_32:
    movs	r6, #1
    add	sl, r6
    ldr	r7, [sp, #76]
    cmp	sl, r7
    blt	.L_loop_9
.L_skip_28:
    movs	r0, #0
    mov	sl, r0
.L_loop_12:
    movs	r1, #0
    mov	r9, r1
    add	r1, sp, #24
    ldr	r2, [sp, #88]
    lsl	r0, r2, #1
    add	r4, r1, r0
.L_loop_11:
    movs	r0, #11
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r0, r9
    ldr	r6, =PlayerDuelData
    ldr	r7, =TargetSelect - PlayerDuelData
    add	r1, r6, r7
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    bne	.L_skip_34
    b	.L_skip_35
.L_skip_34:
    movs	r1, #127
    and	r1, r5
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_36
    b	.L_skip_35
.L_skip_36:
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r6
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_37
    b	.L_skip_35
.L_skip_37:
    add	r0, r5, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    movs	r0, #0
    mov	ip, r0
    movs	r1, #0
    ldr	r2, [sp, #76]
    cmp	ip, r2
    bge	.L_skip_38
.L_loop_10:
    mov	r3, sp
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    cmp	r0, r5
    bne	.L_skip_39
    movs	r6, #1
    mov	ip, r6
.L_skip_39:
    add	r1, #1
    ldr	r0, [sp, #76]
    cmp	r1, r0
    bge	.L_skip_38
    mov	r2, ip
    cmp	r2, #0
    beq	.L_loop_10
.L_skip_38:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r3, r1, r0
    ldr	r6, =PlayerDuelData
    add	r6, r6, r3
    mov	r8, r6
    ldrh	r0, [r6, #36]
    lsl	r6, r0, #17
    lsr	r0, r6, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    ldr	r1, =PlayerDuelData
    cmp	r0, #21
    beq	.L_skip_40
    cmp	r0, #22
    beq	.L_skip_41
    movs	r2, #0
    movs	r0, #4
    ldr	r6, [sp, #84]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_42
    add	r0, r3, r1
    add	r0, #61
    ldrb	r0, [r0, #0]
    cmp	r0, #2
    bgt	.L_skip_42
    b	.L_skip_43
    .ltorg
.L_skip_40:
    movs	r2, #0
    movs	r0, #2
    ldr	r1, [sp, #84]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_44
    cmp	r7, #0
    bne	.L_skip_45
    mov	r3, ip
    cmp	r3, #0
    bne	.L_skip_45
    movs	r6, #128
    lsl	r6, r6, #1
    add	r1, r6, #0
    add	r0, r5, #0
    orr	r0, r1
    strh	r0, [r4, #0]
    add	r4, #2
    ldr	r0, [sp, #88]
    add	r0, #1
    str	r0, [sp, #88]
    b	.L_skip_45
.L_skip_44:
    cmp	r7, #0
    beq	.L_skip_45
    strh	r5, [r4, #0]
    add	r4, #2
    ldr	r1, [sp, #88]
    add	r1, #1
    str	r1, [sp, #88]
    movs	r2, #1
.L_skip_45:
    ldr	r3, [sp, #96]
    cmp	r3, #0
    beq	.L_skip_35
    ldr	r6, [sp, #92]
    cmp	r6, #0
    bne	.L_skip_35
    ldr	r0, [sp, #100]
    cmp	r5, r0
    bne	.L_skip_35
    cmp	r7, #0
    beq	.L_skip_35
    cmp	r2, #0
    bne	.L_skip_35
    b	.L_skip_46
.L_skip_41:
    movs	r2, #1
    ldr	r3, [sp, #84]
    and	r2, r3
    movs	r0, #4
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_47
    lsr	r0, r6, #15
    ldr	r6, =card_stats
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #3
    bne	.L_skip_48
    movs	r2, #1
.L_skip_48:
    mov	r0, r8
    add	r0, #61
    ldrb	r0, [r0, #0]
    cmp	r0, #2
    bgt	.L_skip_47
    cmp	r0, #1
    blt	.L_skip_47
    movs	r2, #1
.L_skip_47:
    cmp	r2, #0
    beq	.L_skip_49
    cmp	r7, #0
    bne	.L_skip_35
    movs	r7, #128
    lsl	r7, r7, #1
    add	r0, r7, #0
    orr	r5, r0
    strh	r5, [r4, #0]
    add	r4, #2
    ldr	r0, [sp, #88]
    add	r0, #1
    str	r0, [sp, #88]
    b	.L_skip_35
    .ltorg
.L_skip_49:
    cmp	r7, #0
    beq	.L_skip_35
.L_skip_46:
    strh	r5, [r4, #0]
    add	r4, #2
    ldr	r1, [sp, #88]
    add	r1, #1
    str	r1, [sp, #88]
    b	.L_skip_35
.L_skip_43:
    cmp	r0, #1
    blt	.L_skip_42
    movs	r2, #1
.L_skip_42:
    cmp	r2, #0
    beq	.L_skip_50
    cmp	r7, #0
    bne	.L_skip_35
    movs	r2, #128
    lsl	r2, r2, #1
    add	r0, r2, #0
    orr	r5, r0
    strh	r5, [r4, #0]
    add	r4, #2
    ldr	r3, [sp, #88]
    add	r3, #1
    str	r3, [sp, #88]
    b	.L_skip_35
.L_skip_50:
    cmp	r7, #0
    beq	.L_skip_35
    strh	r5, [r4, #0]
    add	r4, #2
    ldr	r6, [sp, #88]
    add	r6, #1
    str	r6, [sp, #88]
.L_skip_35:
    movs	r7, #1
    add	r9, r7
    mov	r0, r9
    cmp	r0, #10
    bgt	.L_skip_51
    b	.L_loop_11
.L_skip_51:
    movs	r1, #1
    add	sl, r1
    mov	r2, sl
    cmp	r2, #1
    bgt	.L_skip_52
    b	.L_loop_12
.L_skip_52:
    movs	r3, #0
    mov	sl, r3
    ldr	r4, [sp, #108]
    ldr	r0, =PlayerDuelData
    ldr	r6, =TargetSelect - PlayerDuelData
    add	r5, r0, r6
    movs	r3, #1
.L_loop_14:
    mov	r7, sl
    lsl	r1, r7, #1
    add	r1, r4, r1
    movs	r0, #0
    strh	r0, [r1, #0]
    mov	r9, r0
    movs	r0, #1
    add	r0, sl
    mov	r8, r0
    add	r2, r1, #0
    movs	r0, #11
    mov	r1, sl
    mul	r1, r0
    add	r0, r1, #0
    add	r1, r0, r5
.L_loop_13:
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_53
    add	r0, r3, #0
    mov	r6, r9
    lsl	r0, r6
    ldrh	r7, [r2, #0]
    orr	r0, r7
    strh	r0, [r2, #0]
.L_skip_53:
    add	r1, #1
    movs	r0, #1
    add	r9, r0
    mov	r6, r9
    cmp	r6, #9
    ble	.L_loop_13
    mov	sl, r8
    mov	r7, sl
    cmp	r7, #1
    ble	.L_loop_14
    bl	CleanupCardActions
    movs	r0, #0
    mov	sl, r0
    ldr	r1, [sp, #88]
    cmp	sl, r1
    bge	.L_skip_54
.L_loop_15:
    add	r1, sp, #24
    mov	r2, sl
    lsl	r0, r2, #1
    add	r1, r1, r0
    ldrb	r4, [r1, #0]
    ldrh	r1, [r1, #0]
    lsr	r5, r1, #8
    movs	r0, #1
    add	r1, r4, #0
    bl	F_08022084
    movs	r0, #79
    add	r1, r4, #0
    add	r2, r5, #0
    bl	DrawDialogueNumber
    add	r0, r4, #0
    add	r1, r5, #0
    ldr	r2, [sp, #108]
    bl	F_0802F73C
    movs	r3, #1
    add	sl, r3
    ldr	r6, [sp, #88]
    cmp	sl, r6
    blt	.L_loop_15
.L_skip_54:
    bl	ProcessCardActions
    ldr	r7, [sp, #88]
    cmp	r7, #0
    bgt	.L_skip_55
.L_skip_2:
    movs	r0, #0
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_55:
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005628
    add	r0, r0, r1
    movs	r1, #2
    ldrb	r2, [r0, #0]
    orr	r1, r2
    movs	r2, #1
    orr	r1, r2
    strb	r1, [r0, #0]
    movs	r0, #1
.L_skip_56:
    add	sp, #124
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
    push	{r4, r5, r6, r7, lr}
    movs	r4, #0
    ldr	r6, =PlayerDuelData
    ldr	r0, =card_number_to_id
    mov	ip, r0
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
.L_loop_17:
    movs	r3, #5
    add	r5, r4, #1
.L_loop_16:
    movs	r0, #11
    mul	r0, r4
    add	r0, r3, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    bne	.L_skip_57
    b	.L_skip_58
.L_skip_57:
    movs	r2, #127
    and	r2, r1
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_59
    b	.L_skip_58
.L_skip_59:
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r0, r0, #4
    lsr	r1, r1, #7
    mul	r1, r7
    add	r0, r0, r1
    add	r0, r0, r6
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SALAMANDRA
    cmp	r1, r0
    beq	.L_skip_60
    cmp	r1, r0
    bgt	.L_skip_61
    ldr	r0, =CARD_CYBER_SHIELD
    cmp	r1, r0
    bgt	.L_skip_62
    sub	r0, #2
    cmp	r1, r0
    bge	.L_skip_60
    sub	r0, #5
    cmp	r1, r0
    bgt	.L_skip_63
    sub	r0, #5
    cmp	r1, r0
    bge	.L_skip_60
    sub	r0, #2
    cmp	r1, r0
    bgt	.L_skip_60
    sub	r0, #2
    b	.L_skip_60
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_63:
    ldr	r0, =0x000010DE
    b	.L_skip_60
    .ltorg
.L_skip_62:
    ldr	r0, =CARD_POWER_OF_KAISHIN
    cmp	r1, r0
    bgt	.L_skip_64
    sub	r0, #6
    cmp	r1, r0
    bge	.L_skip_60
    sub	r0, #3
    b	.L_skip_60
    .ltorg
.L_skip_64:
    ldr	r0, =0x00001232
    b	.L_skip_60
    .ltorg
.L_skip_61:
    ldr	r0, =CARD_ORD_4878
    cmp	r1, r0
    bgt	.L_skip_65
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_60
    sub	r0, #71
    cmp	r1, r0
    beq	.L_skip_60
    cmp	r1, r0
    bgt	.L_skip_66
    sub	r0, #132
    b	.L_skip_60
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_66:
    ldr	r0, =CARD_GUST_FAN
    cmp	r1, r0
    bgt	.L_skip_60
    sub	r0, #1
    b	.L_skip_60
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_65:
    ldr	r0, =CARD_LIGHTNING_BLADE
    cmp	r1, r0
    beq	.L_skip_60
    cmp	r1, r0
    bgt	.L_skip_67
    sub	r0, #212
    cmp	r1, r0
    beq	.L_skip_60
    add	r0, #112
    b	.L_skip_60
    .ltorg
.L_skip_67:
    ldr	r0, =CARD_ORD_5279
    cmp	r1, r0
    beq	.L_skip_60
    cmp	r1, r0
    bgt	.L_skip_68
    sub	r0, #9
    b	.L_skip_60
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_68:
    ldr	r0, =0x000014ED
    b	.L_skip_60
    .ltorg
.L_skip_58:
    add	r3, #1
    cmp	r3, #10
    bgt	.L_skip_60
    b	.L_loop_16
.L_skip_60:
    add	r4, r5, #0
    cmp	r4, #1
    bgt	.L_skip_69
    b	.L_loop_17
.L_skip_69:
    movs	r0, #1
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
