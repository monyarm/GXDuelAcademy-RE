.file "_F_08012460.S"
.thumb
F_08012460:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #64
    add	r7, r1, #0
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #44]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #48]
    movs	r0, #0
    str	r0, [sp, #52]
    ldr	r5, =PlayerDuelData
    movs	r6, #127
    ldr	r4, [sp, #44]
    and	r4, r6
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r3, #128
    ldr	r0, [sp, #44]
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r5, r1, r5
    ldr	r0, [r5, #48]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    and	r3, r1
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    str	r3, [sp, #56]
    add	r0, r1, #0
    mov	r8, r6
    mov	r1, r8
    and	r1, r0
    mov	r8, r1
    ldrh	r2, [r5, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    strh	r0, [r7, #0]
    sub	r4, #100
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    cmp	r4, #26
    bhi	.L_skip
    ldrh	r5, [r5, #36]
    lsl	r2, r5, #17
    lsr	r2, r2, #13
    ldr	r0, =token_records
    sub	r2, #16
    add	r2, r2, r0
    movs	r0, #31
    ldrh	r3, [r2, #8]
    lsr	r1, r3, #8
    and	r1, r0
    movs	r0, #32
    neg	r0, r0
    ldrb	r4, [r7, #2]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r7, #2]
    ldrb	r5, [r2, #8]
    lsl	r3, r5, #5
    movs	r1, #31
    and	r0, r1
    orr	r0, r3
    strb	r0, [r7, #2]
    movs	r1, #15
    ldrb	r6, [r2, #10]
    and	r1, r6
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r7, #3]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r7, #3]
    ldrh	r0, [r2, #12]
    str	r0, [r7, #4]
    ldrh	r0, [r2, #14]
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r3, =card_stats
    ldrh	r4, [r7, #0]
    lsl	r0, r4, #2
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r6, #248
    lsl	r6, r6, #17
    mov	r9, r6
    and	r0, r6
    movs	r1, #31
    lsr	r0, r0, #20
    movs	r6, #32
    neg	r6, r6
    add	r2, r6, #0
    ldrb	r4, [r7, #2]
    and	r2, r4
    orr	r2, r0
    strb	r2, [r7, #2]
    lsl	r0, r2, #27
    lsr	r0, r0, #27
    ldrh	r4, [r7, #0]
    cmp	r0, #21
    beq	.L_skip_3
    cmp	r0, #22
    beq	.L_skip_2
    b	.L_skip_9
.L_skip_2:
    movs	r0, #31
    and	r2, r0
    strb	r2, [r7, #2]
    bl	.L_F_08015980
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #31
    mov	r9, r0
    mov	r3, r9
    and	r3, r2
    movs	r0, #32
    orr	r3, r0
    strb	r3, [r7, #2]
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_METAL_REFLECT_SLIME
    cmp	r1, r0
    beq	.L_skip_6
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =CARD_EMBODIMENT_OF_APOPHIS
    cmp	r1, r0
    beq	.L_skip_5
    bl	.L_F_08015980
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_ORD_5935
    cmp	r1, r0
    beq	.L_skip_7
    add	r0, #218
    cmp	r1, r0
    beq	.L_skip_8
    bl	.L_F_08015980
    .ltorg
.L_skip_5:
    mov	r1, r8
    cmp	r1, #0
    bne	.L_skip_11
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_11
    movs	r0, #20
    mov	r2, r9
    and	r0, r2
    movs	r1, #160
    orr	r0, r1
    strb	r0, [r7, #2]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r7, #3]
    and	r0, r3
    movs	r1, #4
    b	.L_skip_10
.L_skip_6:
    mov	r4, r8
    cmp	r4, #0
    bne	.L_skip_11
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_11
    movs	r0, #14
    mov	r5, r9
    and	r0, r5
    movs	r1, #96
    orr	r0, r1
    strb	r0, [r7, #2]
    movs	r0, #16
    neg	r0, r0
    ldrb	r6, [r7, #3]
    and	r0, r6
    movs	r1, #10
    b	.L_skip_10
.L_skip_7:
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_11
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_11
    movs	r0, #2
    mov	r1, r9
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r7, #2]
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r7, #3]
    and	r0, r2
    movs	r1, #4
    b	.L_skip_10
.L_skip_8:
    mov	r4, r8
    cmp	r4, #0
    bne	.L_skip_11
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_11
    movs	r0, #7
    mov	r5, r9
    and	r0, r5
    movs	r1, #160
    orr	r0, r1
    strb	r0, [r7, #2]
    movs	r0, #16
    neg	r0, r0
    ldrb	r6, [r7, #3]
    and	r0, r6
    movs	r1, #4
    b	.L_skip_10
.L_skip_9:
    lsl	r0, r4, #2
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    mov	r4, r9
    and	r0, r4
    lsr	r0, r0, #20
    and	r0, r1
    add	r1, r6, #0
    and	r1, r2
    orr	r1, r0
    strb	r1, [r7, #2]
    ldrh	r5, [r7, #0]
    lsl	r0, r5, #2
    add	r0, r0, r3
    movs	r2, #224
    ldrb	r0, [r0, #3]
    and	r2, r0
    movs	r0, #31
    and	r1, r0
    orr	r1, r2
    strb	r1, [r7, #2]
    add	r6, r5, #0
    lsl	r0, r6, #2
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    movs	r0, #240
    lsl	r0, r0, #21
    and	r1, r0
    lsr	r1, r1, #25
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r7, #3]
    and	r0, r2
.L_skip_10:
    orr	r0, r1
    strb	r0, [r7, #3]
.L_skip_11:
    add	r1, sp, #20
    add	r2, sp, #24
    ldr	r0, [sp, #44]
    bl	F_08011C10
    ldr	r0, [sp, #20]
    str	r0, [r7, #4]
    ldr	r0, [sp, #24]
.L_skip_12:
    str	r0, [r7, #8]
    mov	r3, r8
    cmp	r3, #0
    beq	.L_skip_17
    cmp	r3, #15
    beq	.L_skip_13
    bl	.L_F_08015980
.L_skip_13:
    bl	F_08011228
    ldr	r1, =CARD_A_LEGENDARY_OCEAN
    cmp	r0, r1
    beq	.L_skip_14
    bl	.L_F_08015980
.L_skip_14:
    add	r0, r7, #0
    movs	r1, #3
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_15
    bl	.L_F_08015980
.L_skip_15:
    ldrb	r2, [r7, #3]
    lsl	r1, r2, #28
    lsr	r0, r1, #28
    cmp	r0, #1
    bhi	.L_skip_16
    bl	.L_F_08015980
.L_skip_16:
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r7, #3]
    bl	.L_F_08015980
    .ltorg
.L_skip_17:
    ldr	r2, =PlayerDuelData
    movs	r3, #127
    ldr	r4, [sp, #44]
    and	r3, r4
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r4, r1, r2
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #27
    cmp	r5, #0
    blt	.L_skip_18
    bl	.L_F_08015980
.L_skip_18:
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_19
    b	.L_skip_55
.L_skip_19:
    ldr	r1, =card_number_to_id
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_CHAOS_NECROMANCER
    cmp	r2, r0
    bne	.L_skip_20
    b	.L_skip_41
.L_skip_20:
    cmp	r2, r0
    bgt	.L_skip_24
    ldr	r0, =CARD_THOUSAND_EYES_RESTRICT
    cmp	r2, r0
    beq	.L_skip_30
    cmp	r2, r0
    bgt	.L_skip_21
    sub	r0, #3
    cmp	r2, r0
    beq	.L_skip_30
    b	.L_skip_55
    .ltorg
.L_skip_21:
    ldr	r0, =CARD_COPYCAT
    cmp	r2, r0
    bne	.L_skip_22
    b	.L_skip_33
.L_skip_22:
    add	r0, #238
    cmp	r2, r0
    bne	.L_skip_23
    b	.L_skip_36
.L_skip_23:
    b	.L_skip_55
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    ldr	r0, =CARD_MOKEY_MOKEY
    cmp	r2, r0
    bne	.L_skip_25
    b	.L_skip_45
.L_skip_25:
    cmp	r2, r0
    bgt	.L_skip_27
    sub	r0, #184
    cmp	r2, r0
    bne	.L_skip_26
    b	.L_skip_44
.L_skip_26:
    b	.L_skip_55
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    ldr	r0, =CARD_RED_GADGET_STRONGHOLD
    cmp	r2, r0
    bne	.L_skip_28
    b	.L_skip_47
.L_skip_28:
    add	r0, #50
    cmp	r2, r0
    bne	.L_skip_29
    b	.L_skip_46
.L_skip_29:
    b	.L_skip_55
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    movs	r0, #0
    str	r0, [r7, #4]
    str	r0, [r7, #8]
    ldr	r6, =PlayerDuelData
    ldr	r4, [sp, #44]
    movs	r3, #127
    and	r4, r3
    movs	r5, #128
    mov	sl, r5
    ldr	r0, [sp, #44]
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r9, r0
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r2, r0, #4
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r0
    mov	r1, r9
    mul	r1, r0
    add	r0, r2, r1
    add	r0, r0, r6
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r5, #0
    cmp	r0, #0
    bne	.L_skip_31
    b	.L_skip_55
.L_skip_31:
    lsl	r0, r5, #1
    add	r0, r0, r2
    add	r0, r0, r1
    add	r1, r6, #0
    add	r1, #64
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #8
    movs	r0, #15
    and	r2, r0
    add	r0, r3, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	ip, r1
    add	r0, r3, #0
    mov	r1, sl
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, ip
    add	r0, r0, r6
    cmp	r2, #6
    bne	.L_skip_32
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_32
    add	r0, r3, #0
    add	r1, sp, #28
    add	r2, sp, #32
    bl	F_08011C10
    ldr	r0, [sp, #28]
    str	r0, [r7, #4]
    ldr	r0, [sp, #32]
    str	r0, [r7, #8]
.L_skip_32:
    add	r5, #1
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r2, r0, #4
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r3
    mov	r1, r9
    mul	r1, r3
    add	r0, r2, r1
    add	r0, r0, r6
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r5, r0
    blt	.L_skip_31
    b	.L_skip_55
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_33:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_34
    b	.L_skip_55
.L_skip_34:
    ldrh	r4, [r4, #56]
    lsl	r0, r4, #24
    lsr	r0, r0, #24
    cmp	r0, #255
    bne	.L_skip_35
    b	.L_skip_55
.L_skip_35:
    add	r1, sp, #36
    add	r2, sp, #40
    bl	F_08011C10
    ldr	r0, [sp, #36]
    str	r0, [r7, #4]
    ldr	r0, [sp, #40]
    str	r0, [r7, #8]
    b	.L_skip_55
.L_skip_36:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_37
    b	.L_skip_55
.L_skip_37:
    movs	r4, #0
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    movs	r0, #11
    ldr	r2, [sp, #56]
    add	r1, r2, #0
    mul	r1, r0
    ldr	r3, =TargetSelect - PlayerDuelData
    add	r0, r6, r3
    add	r3, r1, r0
.L_loop:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_38
    ldr	r0, [sp, #44]
    cmp	r2, r0
    beq	.L_skip_38
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_38
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #10
    bne	.L_skip_38
    movs	r4, #1
.L_skip_38:
    add	r3, #1
    add	r5, #1
    cmp	r5, #4
    bgt	.L_skip_39
    cmp	r4, #0
    beq	.L_loop
.L_skip_39:
    cmp	r4, #0
    beq	.L_skip_40
    b	.L_skip_55
.L_skip_40:
    movs	r0, #250
    lsl	r0, r0, #2
    str	r0, [r7, #4]
    str	r0, [r7, #8]
    b	.L_skip_55
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_41:
    mov	r1, r8
    str	r1, [r7, #4]
    movs	r5, #0
    ldr	r3, [sp, #56]
    add	r2, r3, #0
    mul	r2, r6
    ldr	r4, =PlayerDuelData
    add	r1, r2, r4
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_skip_42
    b	.L_skip_55
.L_skip_42:
    mov	r8, r6
    add	r6, r1, #0
    ldr	r1, =UnkRam_02024B74 - PlayerDuelData
    add	r0, r4, r1
    add	r3, r2, r0
.L_loop_2:
    ldrb	r2, [r3, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #20
    bhi	.L_skip_43
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_43:
    add	r3, #1
    add	r5, #1
    ldr	r0, [r6, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_2
    b	.L_skip_55
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_44:
    ldr	r2, [sp, #56]
    add	r3, r2, #0
    mul	r3, r6
    ldr	r4, =PlayerDuelData
    add	r3, r3, r4
    ldrb	r5, [r3, #31]
    lsr	r0, r5, #3
    add	r4, r3, #0
    add	r4, #32
    movs	r2, #3
    add	r1, r2, #0
    ldrb	r6, [r4, #0]
    and	r1, r6
    lsl	r1, r1, #5
    orr	r1, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r1
    lsl	r0, r0, #4
    str	r0, [r7, #4]
    ldrb	r3, [r3, #31]
    lsr	r0, r3, #3
    ldrb	r4, [r4, #0]
    and	r2, r4
    lsl	r2, r2, #5
    orr	r2, r0
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r0, r0, r2
    lsl	r0, r0, #4
    str	r0, [r7, #8]
    b	.L_skip_55
    .ltorg
.L_skip_45:
    ldr	r1, [sp, #56]
    add	r0, r1, #0
    mul	r0, r6
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    ldr	r3, =0x00002AF0
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    bge	.L_skip_55
    b	.L_skip_54
    .ltorg
.L_skip_46:
    movs	r0, #8
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_55
    ldrh	r1, [r4, #56]
    sub	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #5
    bhi	.L_skip_55
    lsl	r1, r1, #5
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r7, #2]
    b	.L_skip_55
.L_skip_47:
    cmp	r5, #0
    bge	.L_skip_55
    movs	r3, #0
    ldr	r6, =PlayerDuelData
    mov	r8, r1
    movs	r0, #11
    ldr	r2, [sp, #56]
    add	r1, r2, #0
    mul	r1, r0
    ldr	r4, =TargetSelect - PlayerDuelData
    add	r0, r6, r4
    add	r4, r1, r0
    movs	r5, #4
.L_loop_3:
    ldrb	r2, [r4, #0]
    cmp	r2, #255
    beq	.L_skip_53
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_53
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r6
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_53
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_RED_GADGET
    cmp	r2, r0
    beq	.L_skip_50
    cmp	r2, r0
    bgt	.L_skip_48
    sub	r0, #4
    cmp	r2, r0
    beq	.L_skip_49
    b	.L_skip_53
    .ltorg
.L_skip_48:
    ldr	r0, =CARD_YELLOW_GADGET
    cmp	r2, r0
    beq	.L_skip_51
    b	.L_skip_53
    .ltorg
.L_skip_49:
    movs	r0, #1
    b	.L_skip_52
.L_skip_50:
    movs	r0, #2
    b	.L_skip_52
.L_skip_51:
    movs	r0, #4
.L_skip_52:
    orr	r3, r0
.L_skip_53:
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_3
    cmp	r3, #7
    bne	.L_skip_55
.L_skip_54:
    ldr	r0, =0x00000BB8
    str	r0, [r7, #4]
.L_skip_55:
    movs	r0, #12
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_60
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    mov	r8, r6
    ldr	r0, =card_number_to_id
    mov	sl, r0
.L_loop_4:
    movs	r6, #5
    add	r1, r5, #1
    mov	r9, r1
.L_loop_5:
    movs	r0, #11
    mul	r0, r5
    add	r0, r6, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_59
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    mov	r2, r8
    add	r4, r1, r2
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_59
    add	r0, r3, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_59
    ldrh	r2, [r4, #56]
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DNA_SURGERY
    cmp	r1, r0
    beq	.L_skip_56
    ldr	r0, =CARD_DNA_TRANSPLANT
    cmp	r1, r0
    beq	.L_skip_57
    b	.L_skip_59
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_56:
    movs	r0, #4
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_59
    movs	r0, #31
    and	r2, r0
    movs	r4, #32
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r1, [r7, #2]
    and	r0, r1
    orr	r0, r2
    b	.L_skip_58
.L_skip_57:
    movs	r0, #8
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_59
    lsl	r1, r2, #5
    movs	r0, #31
    ldrb	r4, [r7, #2]
    and	r0, r4
    orr	r0, r1
.L_skip_58:
    strb	r0, [r7, #2]
.L_skip_59:
    add	r6, #1
    cmp	r6, #9
    ble	.L_loop_5
    mov	r5, r9
    cmp	r5, #1
    ble	.L_loop_4
.L_skip_60:
    ldr	r4, =PlayerDuelData
    movs	r5, #127
    mov	r9, r5
    ldr	r1, [sp, #44]
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r2, r0, #4
    movs	r6, #128
    mov	r8, r6
    ldr	r0, [sp, #44]
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r6
    add	r0, r2, r1
    add	r0, r0, r4
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r5, #0
    cmp	r0, #0
    bne	.L_F_08012BD8
    bl	.L_F_0801401E
.L_F_08012BD8:
    lsl	r0, r5, #1
    add	r0, r0, r2
    add	r0, r0, r1
    add	r1, r4, #0
    add	r1, #64
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r2, #15
    and	r2, r0
    lsr	r0, r0, #4
    mov	ip, r0
    add	r0, r3, #0
    mov	r1, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r9, r1
    add	r0, r3, #0
    mov	r1, r8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    mov	r6, r9
    add	r1, r6, r0
    add	r1, r1, r4
    ldrh	r4, [r1, #36]
    lsl	r0, r4, #17
    lsr	r4, r0, #17
    ldrh	r6, [r1, #56]
    add	r0, r1, #0
    add	r0, #58
    ldrb	r0, [r0, #0]
    mov	sl, r0
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r8
    and	r1, r0
    lsl	r0, r1, #16
    lsr	r0, r0, #23
    str	r0, [sp, #60]
    sub	r0, r2, #1
    add	r2, r5, #1
    mov	r9, r2
    cmp	r0, #14
    bls	.L_skip_61
    bl	.L_F_08013FE4
.L_skip_61:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case_3
    .word .L_case_2
    .word .L_F_08013FE4
    .word .L_F_08013FE4
    .word .L_case_4
    .word .L_F_08013FE4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_8
    .word .L_case_9
    .word .L_case_7
    .word .L_case_10
    .word .L_case_11
.L_case:
    add	r0, r3, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    add	r3, r5, #1
    mov	r9, r3
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    beq	.L_skip_62
    bl	.L_F_08013B40
.L_skip_62:
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_SWORD_OF_DEEP_SEATED
    cmp	r2, r0
    bne	.L_skip_63
    bl	.L_F_080135B4
.L_skip_63:
    cmp	r2, r0
    ble	.L_skip_64
    b	.L_skip_111
.L_skip_64:
    ldr	r0, =CARD_CYBER_SHIELD
    cmp	r2, r0
    bne	.L_skip_65
    b	.L_skip_198
.L_skip_65:
    cmp	r2, r0
    ble	.L_skip_66
    b	.L_skip_88
.L_skip_66:
    sub	r0, #9
    cmp	r2, r0
    bne	.L_skip_67
    b	.L_skip_177
.L_skip_67:
    cmp	r2, r0
    bgt	.L_skip_77
    sub	r0, #4
    cmp	r2, r0
    bne	.L_skip_68
    b	.L_skip_169
.L_skip_68:
    cmp	r2, r0
    bgt	.L_skip_72
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_69
    b	.L_skip_163
.L_skip_69:
    cmp	r2, r0
    ble	.L_skip_70
    b	.L_skip_166
.L_skip_70:
    sub	r0, #1
    cmp	r2, r0
    bne	.L_skip_71
    b	.L_skip_160
.L_skip_71:
    bl	.L_F_08013B40
    .ltorg
.L_skip_72:
    ldr	r0, =CARD_INSECT_ARMOR_WITH_LASER_CANNON
    cmp	r2, r0
    bne	.L_skip_73
    b	.L_skip_171
.L_skip_73:
    cmp	r2, r0
    ble	.L_skip_74
    b	.L_skip_174
.L_skip_74:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_75
    bl	.L_F_08013B40
.L_skip_75:
    movs	r0, #31
    ldrb	r3, [r7, #2]
    and	r0, r3
    cmp	r0, #10
    beq	.L_skip_76
    bl	.L_F_08013B40
.L_skip_76:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    add	r0, r0, r1
    str	r0, [r7, #8]
    bl	.L_F_08013A0A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_77:
    ldr	r0, =CARD_SILVER_BOW_AND_ARROW
    cmp	r2, r0
    bne	.L_skip_78
    b	.L_skip_185
.L_skip_78:
    cmp	r2, r0
    bgt	.L_skip_83
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_79
    b	.L_skip_180
.L_skip_79:
    cmp	r2, r0
    ble	.L_skip_80
    b	.L_skip_183
.L_skip_80:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_81
    bl	.L_F_08013B40
.L_skip_81:
    add	r0, r7, #0
    movs	r1, #3
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_82
    bl	.L_F_08013B40
.L_skip_82:
    ldr	r0, [r7, #4]
    movs	r1, #200
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    sub	r0, #200
    str	r0, [r7, #8]
    b	.L_skip_124
    .ltorg
.L_skip_83:
    movs	r0, #135
    lsl	r0, r0, #5
    cmp	r2, r0
    bne	.L_skip_84
    b	.L_skip_190
.L_skip_84:
    cmp	r2, r0
    bge	.L_skip_85
    b	.L_skip_188
.L_skip_85:
    add	r0, #1
    cmp	r2, r0
    bne	.L_skip_86
    b	.L_skip_192
.L_skip_86:
    add	r0, #1
    cmp	r2, r0
    bne	.L_skip_87
    b	.L_skip_195
.L_skip_87:
    bl	.L_F_08013B40
.L_skip_88:
    ldr	r0, =CARD_FOLLOW_WIND
    cmp	r2, r0
    bne	.L_skip_89
    b	.L_skip_222
.L_skip_89:
    cmp	r2, r0
    bgt	.L_skip_99
    sub	r0, #4
    cmp	r2, r0
    bne	.L_skip_90
    b	.L_skip_213
.L_skip_90:
    cmp	r2, r0
    bgt	.L_skip_94
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_91
    b	.L_skip_208
.L_skip_91:
    cmp	r2, r0
    ble	.L_skip_92
    b	.L_skip_210
.L_skip_92:
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_93
    b	.L_skip_205
.L_skip_93:
    bl	.L_F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_94:
    ldr	r0, =CARD_MACHINE_CONVERSION_FACTORY
    cmp	r2, r0
    bne	.L_skip_95
    b	.L_skip_216
.L_skip_95:
    cmp	r2, r0
    ble	.L_skip_96
    b	.L_skip_219
.L_skip_96:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_97
    bl	.L_F_08013B40
.L_skip_97:
    add	r0, r7, #0
    movs	r1, #5
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_98
    bl	.L_F_08013B40
.L_skip_98:
    ldr	r0, [r7, #4]
    movs	r4, #200
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    sub	r0, #200
    str	r0, [r7, #8]
    bl	.L_F_080137F2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_99:
    ldr	r0, =CARD_METALMORPH
    cmp	r2, r0
    bne	.L_skip_100
    b	.L_skip_233
.L_skip_100:
    cmp	r2, r0
    bgt	.L_skip_105
    sub	r0, #7
    cmp	r2, r0
    bne	.L_skip_101
    b	.L_skip_228
.L_skip_101:
    cmp	r2, r0
    bgt	.L_skip_103
    ldr	r0, =CARD_POWER_OF_KAISHIN
    cmp	r2, r0
    bne	.L_skip_102
    b	.L_skip_225
.L_skip_102:
    bl	.L_F_08013B40
    .ltorg
.L_skip_103:
    ldr	r0, =CARD_SALAMANDRA
    cmp	r2, r0
    bne	.L_skip_104
    b	.L_skip_230
.L_skip_104:
    b	.L_skip_159
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_105:
    ldr	r0, =0x000012C6
    cmp	r2, r0
    bne	.L_skip_106
    b	.L_skip_238
.L_skip_106:
    cmp	r2, r0
    bgt	.L_skip_108
    sub	r0, #132
    cmp	r2, r0
    bne	.L_skip_107
    b	.L_skip_235
.L_skip_107:
    bl	.L_F_08013B40
    .ltorg
.L_skip_108:
    ldr	r0, =CARD_BURNING_SPEAR
    cmp	r2, r0
    bne	.L_skip_109
    b	.L_skip_243
.L_skip_109:
    add	r0, #1
    cmp	r2, r0
    bne	.L_skip_110
    b	.L_skip_246
.L_skip_110:
    bl	.L_F_080138FE
    .ltorg
.L_skip_111:
    ldr	r0, =CARD_Z_METAL_TANK
    cmp	r2, r0
    bne	.L_skip_112
    bl	.L_F_08013A9C
.L_skip_112:
    cmp	r2, r0
    ble	.L_skip_113
    b	.L_skip_136
.L_skip_113:
    ldr	r0, =CARD_SCROLL_OF_BEWITCHMENT
    cmp	r2, r0
    bne	.L_skip_114
    bl	.L_F_080136C2
.L_skip_114:
    cmp	r2, r0
    bgt	.L_skip_125
    sub	r0, #201
    cmp	r2, r0
    bne	.L_skip_115
    b	.L_skip_257
.L_skip_115:
    cmp	r2, r0
    bgt	.L_skip_120
    sub	r0, #122
    cmp	r2, r0
    bne	.L_skip_116
    b	.L_skip_253
.L_skip_116:
    cmp	r2, r0
    bgt	.L_skip_118
    sub	r0, #11
    cmp	r2, r0
    bne	.L_skip_117
    b	.L_skip_250
.L_skip_117:
    bl	.L_F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_118:
    ldr	r0, =CARD_ORD_4890
    cmp	r2, r0
    bne	.L_skip_119
    b	.L_skip_255
.L_skip_119:
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    bl	.L_F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_120:
    ldr	r0, =CARD_MASK_OF_BRUTALITY
    cmp	r2, r0
    bne	.L_skip_121
    b	.L_skip_262
.L_skip_121:
    cmp	r2, r0
    bgt	.L_skip_123
    sub	r0, #17
    cmp	r2, r0
    bne	.L_skip_122
    b	.L_skip_260
.L_skip_122:
    bl	.L_F_08013B40
    .ltorg
.L_skip_123:
    ldr	r0, =CARD_LIGHTNING_BLADE
    cmp	r2, r0
    bne	.L_skip_124
    b	.L_skip_264
.L_skip_124:
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    bl	.L_F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_125:
    ldr	r0, =CARD_CYCLON_LASER
    cmp	r2, r0
    bne	.L_skip_126
    bl	.L_F_08013804
.L_skip_126:
    cmp	r2, r0
    bgt	.L_skip_130
    sub	r0, #57
    cmp	r2, r0
    bne	.L_skip_127
    bl	.L_F_08013758
.L_skip_127:
    cmp	r2, r0
    bge	.L_skip_128
    b	.L_skip_268
.L_skip_128:
    add	r0, #10
    cmp	r2, r0
    bne	.L_skip_129
    bl	.L_F_080137A8
.L_skip_129:
    bl	.L_F_08013B40
    .ltorg
.L_skip_130:
    ldr	r0, =CARD_CESTUS_OF_DAGLA
    cmp	r2, r0
    bne	.L_skip_131
    bl	.L_F_0801387A
.L_skip_131:
    cmp	r2, r0
    bgt	.L_skip_133
    sub	r0, #78
    cmp	r2, r0
    bne	.L_skip_132
    bl	.L_F_08013830
.L_skip_132:
    bl	.L_F_08013B40
    .ltorg
.L_skip_133:
    ldr	r0, =CARD_ORD_5388
    cmp	r2, r0
    bne	.L_skip_134
    bl	.L_F_0801389C
.L_skip_134:
    add	r0, #164
    cmp	r2, r0
    bne	.L_skip_135
    bl	.L_F_08013A80
.L_skip_135:
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    bl	.L_F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_136:
    ldr	r0, =CARD_ORD_5725
    cmp	r2, r0
    bne	.L_skip_137
    bl	.L_F_0801393E
.L_skip_137:
    cmp	r2, r0
    bgt	.L_skip_149
    sub	r0, #134
    cmp	r2, r0
    bne	.L_skip_138
    bl	.L_F_08013B02
.L_skip_138:
    cmp	r2, r0
    bgt	.L_skip_143
    sub	r0, #8
    cmp	r2, r0
    bne	.L_skip_139
    bl	.L_F_08013ACA
.L_skip_139:
    cmp	r2, r0
    bgt	.L_skip_141
    sub	r0, #1
    cmp	r2, r0
    bne	.L_skip_140
    bl	.L_F_08013AAE
.L_skip_140:
    bl	.L_F_08013B40
    .ltorg
.L_skip_141:
    ldr	r0, =CARD_ZOMBIE_TIGER
    cmp	r2, r0
    bne	.L_skip_142
    bl	.L_F_08013ADC
.L_skip_142:
    bl	.L_F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_143:
    movs	r0, #177
    lsl	r0, r0, #5
    cmp	r2, r0
    bne	.L_skip_144
    bl	.L_F_08013B02
.L_skip_144:
    cmp	r2, r0
    bgt	.L_skip_146
    sub	r0, #61
    cmp	r2, r0
    bne	.L_skip_145
    bl	.L_F_080138C8
.L_skip_145:
    bl	.L_F_08013B40
.L_skip_146:
    ldr	r0, =CARD_BIG_BANG_SHOT
    cmp	r2, r0
    bne	.L_skip_147
    bl	.L_F_0801390A
.L_skip_147:
    add	r0, #55
    cmp	r2, r0
    bne	.L_skip_148
    bl	.L_F_08013920
.L_skip_148:
    bl	.L_F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_149:
    ldr	r0, =CARD_ORD_5729
    cmp	r2, r0
    bne	.L_skip_150
    bl	.L_F_08013990
.L_skip_150:
    cmp	r2, r0
    bgt	.L_skip_154
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_151
    bl	.L_F_08013958
.L_skip_151:
    cmp	r2, r0
    ble	.L_skip_152
    bl	.L_F_0801396E
.L_skip_152:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_153
    bl	.L_F_08013B40
.L_skip_153:
    ldr	r0, [r7, #4]
    movs	r5, #250
    lsl	r5, r5, #1
    bl	.L_F_08013B3C
    .ltorg
.L_skip_154:
    ldr	r0, =CARD_FUSION_WEAPON
    cmp	r2, r0
    bne	.L_skip_155
    bl	.L_F_08013A1C
.L_skip_155:
    cmp	r2, r0
    bgt	.L_skip_157
    ldr	r0, =CARD_FUHMA_SHURIKEN
    cmp	r2, r0
    bne	.L_skip_156
    bl	.L_F_080139A8
.L_skip_156:
    bl	.L_F_08013B40
    .ltorg
.L_skip_157:
    ldr	r0, =CARD_RITUAL_WEAPON
    cmp	r2, r0
    bne	.L_skip_158
    bl	.L_F_08013A4C
.L_skip_158:
    ldr	r0, =CARD_DOITSU
    cmp	r2, r0
    bne	.L_skip_159
    bl	.L_F_08013B24
.L_skip_159:
    add	r5, #1
    mov	r9, r5
    ldr	r6, [sp, #52]
    add	r6, #1
    mov	r8, r6
    bl	.L_F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_160:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_161
    bl	.L_F_08013B40
.L_skip_161:
    movs	r0, #31
    ldrb	r3, [r7, #2]
    and	r0, r3
    cmp	r0, #15
    beq	.L_skip_162
    bl	.L_F_08013B40
.L_skip_162:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	.L_F_08013AF6
.L_skip_163:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_164
    bl	.L_F_08013B40
.L_skip_164:
    add	r0, r7, #0
    movs	r1, #2
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_165
    bl	.L_F_08013B40
.L_skip_165:
    ldr	r0, [r7, #4]
    movs	r5, #200
    lsl	r5, r5, #1
    add	r0, r0, r5
    b	.L_skip_249
.L_skip_166:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_167
    bl	.L_F_08013B40
.L_skip_167:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #3
    beq	.L_skip_168
    bl	.L_F_08013B40
.L_skip_168:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	.L_F_08013AF6
.L_skip_169:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_170
    bl	.L_F_08013B40
.L_skip_170:
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #2
    add	r0, r0, r4
    bl	.L_F_08013B3E
.L_skip_171:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_172
    bl	.L_F_08013B40
.L_skip_172:
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    cmp	r0, #10
    beq	.L_skip_173
    bl	.L_F_08013B40
.L_skip_173:
    ldr	r0, [r7, #4]
    movs	r1, #175
    lsl	r1, r1, #2
    add	r0, r0, r1
    bl	.L_F_08013B3E
.L_skip_174:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    cmp	r0, #0
    bne	.L_skip_175
    bl	.L_F_08013B40
.L_skip_175:
    add	r0, r7, #0
    movs	r1, #1
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_176
    bl	.L_F_08013B40
.L_skip_176:
    ldr	r0, [r7, #4]
    movs	r4, #200
    lsl	r4, r4, #1
    add	r0, r0, r4
    b	.L_skip_249
.L_skip_177:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_178
    bl	.L_F_08013B40
.L_skip_178:
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    cmp	r0, #11
    beq	.L_skip_179
    bl	.L_F_08013B40
.L_skip_179:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	.L_F_08013AF6
.L_skip_180:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_181
    bl	.L_F_08013B40
.L_skip_181:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #13
    beq	.L_skip_182
    bl	.L_F_08013B40
.L_skip_182:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	.L_F_08013AF6
.L_skip_183:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    cmp	r0, #0
    bne	.L_skip_184
    bl	.L_F_08013B40
.L_skip_184:
    ldr	r0, [r7, #4]
    movs	r5, #250
    lsl	r5, r5, #1
    bl	.L_F_08013B3C
.L_skip_185:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_186
    bl	.L_F_08013B40
.L_skip_186:
    movs	r0, #31
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #17
    beq	.L_skip_187
    bl	.L_F_08013B40
.L_skip_187:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	.L_F_08013AF6
.L_skip_188:
    movs	r0, #2
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    cmp	r0, #0
    bne	.L_skip_189
    bl	.L_F_08013B40
.L_skip_189:
    ldr	r0, [r7, #8]
    movs	r4, #200
    lsl	r4, r4, #2
    add	r0, r0, r4
    str	r0, [r7, #8]
    bl	.L_F_08013B40
.L_skip_190:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_191
    bl	.L_F_08013B40
.L_skip_191:
    ldr	r0, [r7, #4]
    movs	r1, #175
    lsl	r1, r1, #2
    bl	.L_F_08013AF6
.L_skip_192:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_193
    bl	.L_F_08013B40
.L_skip_193:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #1
    beq	.L_skip_194
    bl	.L_F_08013B40
.L_skip_194:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	.L_F_08013AF6
.L_skip_195:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    cmp	r0, #0
    bne	.L_skip_196
    bl	.L_F_08013B40
.L_skip_196:
    movs	r0, #31
    ldrb	r5, [r7, #2]
    and	r0, r5
    cmp	r0, #19
    beq	.L_skip_197
    bl	.L_F_08013B40
.L_skip_197:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	.L_F_08013AF6
.L_skip_198:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_199
    bl	.L_F_08013B40
.L_skip_199:
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CYBER_HARPIE_LADY
    cmp	r1, r0
    beq	.L_skip_204
    cmp	r1, r0
    bgt	.L_skip_201
    ldr	r0, =CARD_HARPIE_LADY_SISTERS
    cmp	r1, r0
    ble	.L_skip_200
    bl	.L_F_08013B40
.L_skip_200:
    sub	r0, #1
    b	.L_skip_203
    .ltorg
.L_skip_201:
    ldr	r0, =CARD_HARPIE_LADY_3
    cmp	r1, r0
    ble	.L_skip_202
    bl	.L_F_08013B40
.L_skip_202:
    sub	r0, #2
.L_skip_203:
    cmp	r1, r0
    bge	.L_skip_204
    bl	.L_F_08013B40
.L_skip_204:
    ldr	r0, [r7, #4]
    movs	r3, #250
    lsl	r3, r3, #1
    b	.L_skip_299
    .ltorg
.L_skip_205:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_206
    b	.L_F_08013B40
.L_skip_206:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #12
    beq	.L_skip_207
    b	.L_F_08013B40
.L_skip_207:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	.L_F_08013AF6
.L_skip_208:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_209
    b	.L_F_08013B40
.L_skip_209:
    ldr	r0, [r7, #4]
    movs	r4, #175
    lsl	r4, r4, #2
    add	r0, r0, r4
    b	.L_F_08013B3E
.L_skip_210:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_211
    b	.L_F_08013B40
.L_skip_211:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #2
    beq	.L_skip_212
    b	.L_F_08013B40
.L_skip_212:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	.L_F_08013AF6
.L_skip_213:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_214
    b	.L_F_08013B40
.L_skip_214:
    movs	r0, #31
    ldrb	r4, [r7, #2]
    and	r0, r4
    cmp	r0, #18
    beq	.L_skip_215
    b	.L_F_08013B40
.L_skip_215:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	.L_F_08013AF6
.L_skip_216:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_217
    b	.L_F_08013B40
.L_skip_217:
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    cmp	r0, #7
    beq	.L_skip_218
    b	.L_F_08013B40
.L_skip_218:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	.L_F_08013AF6
.L_skip_219:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_220
    b	.L_F_08013B40
.L_skip_220:
    movs	r0, #31
    ldrb	r3, [r7, #2]
    and	r0, r3
    cmp	r0, #9
    beq	.L_skip_221
    b	.L_F_08013B40
.L_skip_221:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	.L_F_08013AF6
.L_skip_222:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_223
    b	.L_F_08013B40
.L_skip_223:
    movs	r0, #31
    ldrb	r5, [r7, #2]
    and	r0, r5
    cmp	r0, #16
    beq	.L_skip_224
    b	.L_F_08013B40
.L_skip_224:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	.L_F_08013AF6
.L_skip_225:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_226
    b	.L_F_08013B40
.L_skip_226:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #14
    beq	.L_skip_227
    b	.L_F_08013B40
.L_skip_227:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	.L_F_08013AF6
.L_skip_228:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_229
    b	.L_F_08013B40
.L_skip_229:
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    b	.L_F_08013B3E
.L_skip_230:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_231
    b	.L_F_08013B40
.L_skip_231:
    add	r0, r7, #0
    movs	r1, #4
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_232
    b	.L_F_08013B40
.L_skip_232:
    ldr	r0, [r7, #4]
    movs	r2, #175
    lsl	r2, r2, #2
    add	r0, r0, r2
    b	.L_F_08013B3E
.L_skip_233:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_234
    b	.L_F_08013B40
.L_skip_234:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	.L_F_08013AF6
.L_skip_235:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    ldr	r5, [sp, #52]
    add	r5, #1
    mov	r8, r5
    cmp	r0, #0
    bne	.L_skip_236
    b	.L_F_08013B40
.L_skip_236:
    add	r0, r7, #0
    movs	r1, #1
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_237
    b	.L_F_08013B40
.L_skip_237:
    ldr	r0, [r7, #4]
    movs	r6, #175
    lsl	r6, r6, #2
    add	r0, r0, r6
    b	.L_F_08013B3E
.L_skip_238:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_239
    b	.L_F_08013B40
.L_skip_239:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #7
    beq	.L_skip_240
    b	.L_F_08013B40
.L_skip_240:
    cmp	r6, #1
    bne	.L_skip_241
    b	.L_skip_298
.L_skip_241:
    cmp	r6, #2
    beq	.L_skip_242
    b	.L_F_08013B40
.L_skip_242:
    ldr	r0, [r7, #8]
    movs	r6, #175
    lsl	r6, r6, #2
    add	r0, r0, r6
    str	r0, [r7, #8]
    b	.L_F_080138FE
.L_skip_243:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_244
    b	.L_F_08013B40
.L_skip_244:
    add	r0, r7, #0
    movs	r1, #4
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_245
    b	.L_F_08013B40
.L_skip_245:
    ldr	r0, [r7, #4]
    movs	r3, #200
    lsl	r3, r3, #1
    add	r0, r0, r3
    b	.L_skip_249
.L_skip_246:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    ldr	r5, [sp, #52]
    add	r5, #1
    mov	r8, r5
    cmp	r0, #0
    bne	.L_skip_247
    b	.L_F_08013B40
.L_skip_247:
    add	r0, r7, #0
    movs	r1, #6
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_248
    b	.L_F_08013B40
.L_skip_248:
    ldr	r0, [r7, #4]
    movs	r6, #200
    lsl	r6, r6, #1
    add	r0, r0, r6
.L_skip_249:
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    sub	r0, #200
    str	r0, [r7, #8]
    b	.L_F_08013B40
.L_F_080135B4:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    b	.L_skip_303
.L_skip_250:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    cmp	r0, #0
    bne	.L_skip_251
    b	.L_F_08013B40
.L_skip_251:
    movs	r0, #31
    ldrb	r4, [r7, #2]
    and	r0, r4
    cmp	r0, #7
    bne	.L_skip_252
    b	.L_F_08013B40
.L_skip_252:
    mov	r5, sl
    lsl	r0, r5, #2
    add	r0, sl
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    b	.L_F_08013B3E
.L_skip_253:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_254
    b	.L_F_08013B40
.L_skip_254:
    ldr	r0, [r7, #4]
    ldr	r1, =0xFFFFFE0C
    b	.L_F_08013AF6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_255:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_256
    b	.L_F_08013B40
.L_skip_256:
    ldr	r0, [r7, #4]
    movs	r3, #175
    lsl	r3, r3, #2
    add	r0, r0, r3
    movs	r1, #200
    mov	r4, sl
    mul	r4, r1
    add	r1, r4, #0
    sub	r0, r0, r1
    b	.L_F_08013B3E
.L_skip_257:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_258
    b	.L_F_08013B40
.L_skip_258:
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    cmp	r0, #15
    beq	.L_skip_259
    b	.L_F_08013B40
.L_skip_259:
    ldr	r0, [r7, #4]
    movs	r1, #175
    lsl	r1, r1, #2
    add	r0, r0, r1
    b	.L_F_08013B3E
.L_skip_260:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    cmp	r0, #0
    bne	.L_skip_261
    b	.L_F_08013B40
.L_skip_261:
    ldr	r0, [r7, #4]
    ldr	r4, =0xFFFFFE0C
    add	r0, r0, r4
    b	.L_F_08013B3E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_262:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_263
    b	.L_F_08013B40
.L_skip_263:
    ldr	r0, [r7, #4]
    movs	r6, #250
    lsl	r6, r6, #2
    add	r0, r0, r6
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r1, =0xFFFFFC18
    b	.L_skip_304
    .ltorg
.L_skip_264:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    cmp	r0, #0
    bne	.L_skip_265
    b	.L_F_08013B40
.L_skip_265:
    movs	r0, #31
    ldrb	r4, [r7, #2]
    and	r0, r4
    cmp	r0, #15
    beq	.L_skip_266
    b	.L_F_08013B40
.L_skip_266:
    ldr	r0, [r7, #4]
    movs	r5, #200
    lsl	r5, r5, #2
    b	.L_F_08013B3C
.L_F_080136C2:
    movs	r0, #8
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_267
    b	.L_F_08013B40
.L_skip_267:
    lsl	r1, r6, #5
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    b	.L_skip_281
.L_skip_268:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    cmp	r0, #0
    bne	.L_skip_269
    b	.L_F_08013B40
.L_skip_269:
    movs	r4, #0
    ldr	r5, [r7, #4]
    ldr	r6, [r7, #8]
    mov	sl, r6
    movs	r0, #11
    ldr	r2, [sp, #60]
    add	r1, r2, #0
    mul	r1, r0
    ldr	r3, =PlayerDuelData
    ldr	r6, =TargetSelect - PlayerDuelData
    add	r0, r3, r6
    add	r3, r1, r0
    movs	r6, #4
.L_loop_6:
    ldrb	r2, [r3, #0]
    add	r0, r2, #0
    cmp	r0, #255
    beq	.L_skip_270
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_270
    add	r4, #1
.L_skip_270:
    add	r3, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop_6
    lsl	r0, r4, #1
    add	r0, r0, r4
    lsl	r0, r0, #3
    add	r0, r0, r4
    lsl	r0, r0, #5
    b	.L_skip_273
    .ltorg
.L_F_08013758:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_271
    b	.L_F_08013B40
.L_skip_271:
    movs	r2, #0
    ldr	r5, [r7, #4]
    ldr	r3, [r7, #8]
    mov	sl, r3
    movs	r0, #11
    ldr	r4, [sp, #60]
    mul	r0, r4
    ldr	r6, =PlayerDuelData
    add	r0, r6, r0
    ldr	r3, =0x00005615
    add	r1, r0, r3
    movs	r6, #5
.L_loop_7:
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_272
    add	r2, #1
.L_skip_272:
    add	r1, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop_7
    lsl	r0, r2, #5
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r2
    lsl	r0, r0, #2
.L_skip_273:
    add	r1, r5, r0
    str	r1, [r7, #4]
    add	r0, sl
    str	r0, [r7, #8]
    b	.L_F_08013B40
    .ltorg
.L_F_080137A8:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r6, r5, #1
    mov	r9, r6
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_274
    b	.L_F_08013B40
.L_skip_274:
    ldrh	r3, [r7, #0]
    lsl	r0, r3, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_MAGICIAN_GIRL
    cmp	r1, r0
    beq	.L_skip_276
    cmp	r1, r0
    bgt	.L_skip_275
    ldr	r0, =CARD_DARK_MAGICIAN
    cmp	r1, r0
    beq	.L_skip_276
    b	.L_F_08013B40
    .ltorg
.L_skip_275:
    ldr	r0, =CARD_ORD_5165
    cmp	r1, r0
    beq	.L_skip_276
    b	.L_F_08013B40
.L_skip_276:
    ldr	r0, [r7, #4]
    movs	r4, #175
    lsl	r4, r4, #2
    add	r0, r0, r4
    str	r0, [r7, #4]
.L_F_080137F2:
    add	r5, #1
    mov	r9, r5
    ldr	r5, [sp, #52]
    add	r5, #1
    mov	r8, r5
    b	.L_F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08013804:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_277
    b	.L_F_08013B40
.L_skip_277:
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldr	r1, =CARD_GRADIUS
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_278
    b	.L_F_08013B40
.L_skip_278:
    ldr	r0, [r7, #4]
    movs	r3, #150
    lsl	r3, r3, #1
    add	r0, r0, r3
    b	.L_F_08013B3E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08013830:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_279
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    cmp	r0, #15
    bne	.L_skip_279
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    add	r0, r0, r1
    str	r0, [r7, #8]
.L_skip_279:
    movs	r0, #4
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_280
    b	.L_F_08013B40
.L_skip_280:
    movs	r0, #32
    neg	r0, r0
    ldrb	r3, [r7, #2]
    and	r0, r3
    movs	r1, #1
.L_skip_281:
    orr	r0, r1
    strb	r0, [r7, #2]
    b	.L_F_08013B40
.L_F_0801387A:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_282
    b	.L_F_08013B40
.L_skip_282:
    movs	r0, #31
    ldrb	r5, [r7, #2]
    and	r0, r5
    cmp	r0, #17
    beq	.L_skip_283
    b	.L_F_08013B40
.L_skip_283:
    ldr	r0, [r7, #4]
    movs	r6, #250
    lsl	r6, r6, #1
    add	r0, r0, r6
    b	.L_F_08013B3E
.L_F_0801389C:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_284
    b	.L_F_08013B40
.L_skip_284:
    movs	r0, #31
    ldrb	r3, [r7, #2]
    and	r0, r3
    cmp	r0, #15
    beq	.L_skip_285
    b	.L_F_08013B40
.L_skip_285:
    ldr	r0, [r7, #4]
    movs	r4, #200
    lsl	r4, r4, #2
    add	r0, r0, r4
    b	.L_F_08013B3E
.L_F_080138C8:
    movs	r0, #16
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_286
    b	.L_F_08013B40
.L_skip_286:
    ldrb	r2, [r7, #3]
    lsl	r1, r2, #28
    lsr	r0, r1, #28
    cmp	r0, #3
    bls	.L_skip_287
    add	r1, r0, #0
    sub	r1, #2
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r7, #3]
    b	.L_F_08013B40
.L_skip_287:
    movs	r0, #16
    neg	r0, r0
    and	r0, r2
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r7, #3]
.L_F_080138FE:
    add	r5, #1
    mov	r9, r5
    ldr	r0, [sp, #52]
    add	r0, #1
    mov	r8, r0
    b	.L_F_08013B40
.L_F_0801390A:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_288
    b	.L_F_08013B40
.L_skip_288:
    ldr	r0, [r7, #4]
    movs	r2, #200
    lsl	r2, r2, #1
    add	r0, r0, r2
    b	.L_F_08013B3E
.L_F_08013920:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    cmp	r0, #0
    bne	.L_skip_289
    b	.L_F_08013B40
.L_skip_289:
    ldr	r0, [r7, #4]
    movs	r5, #150
    lsl	r5, r5, #1
    b	.L_F_08013B3C
.L_F_0801393E:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_290
    b	.L_F_08013B40
.L_skip_290:
    ldr	r0, [r7, #4]
    ldr	r1, =0xFFFFFC18
    add	r0, r0, r1
    b	.L_F_08013B3E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08013958:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_291
    b	.L_F_08013B40
.L_skip_291:
    ldr	r0, [r7, #4]
    movs	r3, #250
    lsl	r3, r3, #1
    add	r0, r0, r3
    b	.L_F_08013B3E
.L_F_0801396E:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    ldr	r5, [sp, #52]
    add	r5, #1
    mov	r8, r5
    cmp	r0, #0
    bne	.L_skip_292
    b	.L_F_08013B40
.L_skip_292:
    ldr	r0, [r7, #8]
    movs	r6, #250
    lsl	r6, r6, #1
    add	r0, r0, r6
    str	r0, [r7, #8]
    b	.L_F_08013B40
.L_F_08013990:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_293
    b	.L_F_08013B40
.L_skip_293:
    ldr	r0, [r7, #4]
    ldr	r2, =0xFFFFFE0C
    add	r0, r0, r2
    b	.L_F_08013B3E
    .ltorg
.L_F_080139A8:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r4, r5, #1
    mov	r9, r4
    ldr	r6, [sp, #52]
    add	r6, #1
    mov	r8, r6
    cmp	r0, #0
    bne	.L_skip_294
    b	.L_F_08013B40
.L_skip_294:
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000016B9
    cmp	r1, r0
    bgt	.L_skip_295
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_298
    ldr	r0, =0x0000117B
    b	.L_skip_296
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_295:
    ldr	r0, =CARD_NINJA_GRANDMASTER_SASUKE
    cmp	r1, r0
    beq	.L_skip_298
    cmp	r1, r0
    bgt	.L_skip_297
    sub	r0, #139
.L_skip_296:
    cmp	r1, r0
    beq	.L_skip_298
    b	.L_F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_297:
    ldr	r0, =CARD_WHITE_NINJA
    cmp	r1, r0
    beq	.L_skip_298
    b	.L_F_08013B40
.L_skip_298:
    ldr	r0, [r7, #4]
    movs	r3, #175
    lsl	r3, r3, #2
.L_skip_299:
    add	r0, r0, r3
    str	r0, [r7, #4]
.L_F_08013A0A:
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    b	.L_F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08013A1C:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_300
    b	.L_F_08013B40
.L_skip_300:
    ldrh	r0, [r7, #0]
    bl	F_080DD52C
    cmp	r0, #0
    bne	.L_skip_301
    b	.L_F_08013B40
.L_skip_301:
    ldrb	r6, [r7, #3]
    lsl	r0, r6, #28
    lsr	r0, r0, #28
    cmp	r0, #6
    bls	.L_skip_302
    b	.L_F_08013B40
.L_skip_302:
    ldr	r0, [r7, #4]
    ldr	r1, =0x000005DC
    b	.L_F_08013AF6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08013A4C:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    beq	.L_F_08013B40
    ldrh	r0, [r7, #0]
    bl	F_080DD55C
    cmp	r0, #0
    beq	.L_F_08013B40
    ldrb	r3, [r7, #3]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    cmp	r0, #6
    bhi	.L_F_08013B40
    ldr	r0, [r7, #4]
    ldr	r1, =0x000005DC
    b	.L_F_08013AF6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08013A80:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    ldr	r5, [sp, #52]
    add	r5, #1
    mov	r8, r5
    cmp	r0, #0
    beq	.L_F_08013B40
    ldr	r0, [r7, #4]
    movs	r1, #200
    lsl	r1, r1, #1
    b	.L_F_08013AF6
.L_F_08013A9C:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    beq	.L_F_08013B40
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #2
    b	.L_F_08013AF6
.L_F_08013AAE:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    beq	.L_F_08013B40
    ldr	r0, [r7, #4]
    movs	r1, #200
    lsl	r1, r1, #1
    b	.L_F_08013AF6
.L_F_08013ACA:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    beq	.L_F_08013B40
    ldr	r0, [r7, #4]
    movs	r1, #225
    lsl	r1, r1, #2
    b	.L_F_08013AF6
.L_F_08013ADC:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    ldr	r5, [sp, #52]
    add	r5, #1
    mov	r8, r5
.L_skip_303:
    cmp	r0, #0
    beq	.L_F_08013B40
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #1
.L_F_08013AF6:
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
.L_skip_304:
    add	r0, r0, r1
    str	r0, [r7, #8]
    b	.L_F_08013B40
.L_F_08013B02:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    beq	.L_F_08013B40
    ldr	r0, [r7, #4]
    ldr	r2, =0x00000BB8
    add	r0, r0, r2
    b	.L_F_08013B3E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08013B24:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    cmp	r0, #0
    beq	.L_F_08013B40
    ldr	r0, [r7, #4]
    ldr	r5, =0x000009C4
.L_F_08013B3C:
    add	r0, r0, r5
.L_F_08013B3E:
    str	r0, [r7, #4]
.L_F_08013B40:
    mov	r6, r8
    str	r6, [sp, #52]
    b	.L_F_08013FE4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000013CB
    cmp	r1, r0
    bne	.L_skip_305
    b	.L_skip_341
.L_skip_305:
    cmp	r1, r0
    bgt	.L_skip_313
    sub	r0, #218
    cmp	r1, r0
    bne	.L_skip_306
    b	.L_skip_327
.L_skip_306:
    cmp	r1, r0
    bgt	.L_skip_310
    sub	r0, #34
    cmp	r1, r0
    bne	.L_skip_307
    b	.L_skip_337
.L_skip_307:
    cmp	r1, r0
    bgt	.L_skip_308
    ldr	r0, =CARD_ORD_4268
    cmp	r1, r0
    beq	.L_skip_325
    b	.L_skip_324
    .ltorg
.L_skip_308:
    ldr	r0, =CARD_SKULL_DICE
    cmp	r1, r0
    bne	.L_skip_309
    b	.L_skip_339
.L_skip_309:
    b	.L_skip_324
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_310:
    ldr	r0, =CARD_RUSH_RECKLESSLY
    cmp	r1, r0
    beq	.L_skip_331
    cmp	r1, r0
    bgt	.L_skip_311
    sub	r0, #55
    cmp	r1, r0
    beq	.L_skip_329
    b	.L_skip_324
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_311:
    ldr	r0, =CARD_THE_RELIABLE_GUARDIAN
    cmp	r1, r0
    beq	.L_skip_333
    add	r0, #6
    cmp	r1, r0
    bne	.L_skip_312
    b	.L_skip_335
.L_skip_312:
    b	.L_skip_324
    .ltorg
.L_skip_313:
    ldr	r0, =CARD_CURSE_OF_AGING
    cmp	r1, r0
    bne	.L_skip_314
    b	.L_skip_352
.L_skip_314:
    cmp	r1, r0
    bgt	.L_skip_319
    ldr	r0, =CARD_LIMITER_REMOVAL
    cmp	r1, r0
    bne	.L_skip_315
    b	.L_skip_343
.L_skip_315:
    cmp	r1, r0
    bgt	.L_skip_317
    sub	r0, #27
    cmp	r1, r0
    bne	.L_skip_316
    b	.L_skip_345
.L_skip_316:
    b	.L_skip_324
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_317:
    ldr	r0, =CARD_DEAL_OF_PHANTOM
    cmp	r1, r0
    bne	.L_skip_318
    b	.L_skip_348
.L_skip_318:
    b	.L_skip_324
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_319:
    ldr	r0, =CARD_ORD_5859
    cmp	r1, r0
    bne	.L_skip_320
    b	.L_skip_356
.L_skip_320:
    cmp	r1, r0
    bgt	.L_skip_322
    sub	r0, #21
    cmp	r1, r0
    bne	.L_skip_321
    b	.L_skip_354
.L_skip_321:
    b	.L_skip_324
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_322:
    ldr	r0, =CARD_THE_BIG_MARCH_OF_ANIMALS
    cmp	r1, r0
    bne	.L_skip_323
    b	.L_skip_358
.L_skip_323:
    add	r0, #171
    cmp	r1, r0
    bne	.L_skip_324
    b	.L_skip_360
.L_skip_324:
    add	r5, #1
    mov	r9, r5
    b	.L_F_08013FE4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_325:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_326
    b	.L_F_08013FE4
.L_skip_326:
    ldr	r0, [r7, #4]
    movs	r2, #175
    lsl	r2, r2, #2
    b	.L_skip_347
.L_skip_327:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_328
    b	.L_F_08013FE4
.L_skip_328:
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    b	.L_skip_367
.L_skip_329:
    movs	r0, #2
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_330
    b	.L_F_08013FE4
.L_skip_330:
    ldr	r0, [r7, #8]
    movs	r1, #250
    lsl	r1, r1, #1
    b	.L_skip_370
.L_skip_331:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_332
    b	.L_F_08013FE4
.L_skip_332:
    ldr	r0, [r7, #4]
    movs	r3, #175
    lsl	r3, r3, #2
    b	.L_skip_365
.L_skip_333:
    movs	r0, #2
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_334
    b	.L_F_08013FE4
.L_skip_334:
    ldr	r0, [r7, #8]
    movs	r5, #175
    lsl	r5, r5, #2
    add	r0, r0, r5
    str	r0, [r7, #8]
    b	.L_F_08013FE4
.L_skip_335:
    movs	r0, #2
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_336
    b	.L_F_08013FE4
.L_skip_336:
    ldr	r0, [r7, #8]
    ldr	r1, =0xFFFFFE0C
    b	.L_skip_370
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_337:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_338
    b	.L_F_08013FE4
.L_skip_338:
    movs	r0, #100
    mov	r1, ip
    mul	r1, r0
    ldr	r0, [r7, #4]
    b	.L_skip_369
.L_skip_339:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_340
    b	.L_F_08013FE4
.L_skip_340:
    movs	r0, #100
    mov	r1, ip
    mul	r1, r0
    b	.L_skip_366
.L_skip_341:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_342
    b	.L_F_08013FE4
.L_skip_342:
    add	r0, r6, #1
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
    b	.L_F_08013FE4
.L_skip_343:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_344
    b	.L_F_08013FE4
.L_skip_344:
    ldr	r0, [r7, #4]
    lsl	r0, r0, #1
    str	r0, [r7, #4]
    b	.L_F_08013FE4
.L_skip_345:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_346
    b	.L_F_08013FE4
.L_skip_346:
    ldr	r0, [r7, #4]
    ldr	r2, =0xFFFFFD44
.L_skip_347:
    add	r0, r0, r2
    str	r0, [r7, #4]
    b	.L_F_08013FE4
    .ltorg
.L_skip_348:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_349
    b	.L_F_08013FE4
.L_skip_349:
    movs	r6, #0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    ldr	r4, [sp, #60]
    add	r1, r4, #0
    mul	r1, r2
    ldr	r5, =PlayerDuelData
    add	r3, r1, r5
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip_350
    b	.L_F_08013FE4
.L_skip_350:
    ldr	r0, =card_stats
    mov	sl, r0
    mov	r8, r2
    add	r4, r3, #0
    ldr	r2, =UnkRam_02024B74 - PlayerDuelData
    add	r0, r5, r2
    add	r3, r1, r0
.L_loop_8:
    ldrb	r2, [r3, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, sl
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_351
    ldr	r0, [r7, #4]
    add	r0, #100
    str	r0, [r7, #4]
.L_skip_351:
    add	r3, #1
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_8
    b	.L_F_08013FE4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_352:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_353
    b	.L_F_08013FE4
.L_skip_353:
    ldr	r0, [r7, #4]
    ldr	r1, =0xFFFFFE0C
    b	.L_skip_369
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_354:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_355
    b	.L_F_08013FE4
.L_skip_355:
    ldr	r1, =card_stats
    ldrh	r5, [r7, #0]
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    ldr	r0, =0x000001FF
    and	r2, r0
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #1
    ldr	r0, [r7, #4]
    b	.L_skip_368
    .ltorg
.L_skip_356:
    movs	r0, #2
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_357
    b	.L_F_08013FE4
.L_skip_357:
    ldr	r2, =PlayerDuelData
    movs	r0, #1
    ldr	r1, [sp, #60]
    sub	r0, r0, r1
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r3, [r1, #27]
    lsr	r2, r3, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    movs	r1, #200
    mul	r1, r0
    ldr	r0, [r7, #4]
    b	.L_skip_369
    .ltorg
.L_skip_358:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_359
    b	.L_F_08013FE4
.L_skip_359:
    ldr	r0, [sp, #56]
    movs	r1, #11
    movs	r2, #255
    bl	F_08010CDC
    movs	r1, #200
    mul	r1, r0
    ldr	r0, [r7, #4]
    b	.L_skip_368
.L_skip_360:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_361
    b	.L_F_08013FE4
.L_skip_361:
    ldr	r0, [r7, #4]
    ldr	r1, =0x000005DC
    b	.L_skip_368
    .ltorg
.L_case_3:
    add	r5, #1
    mov	r9, r5
    cmp	r4, #0
    bne	.L_skip_362
    b	.L_F_08013FE4
.L_skip_362:
    ldr	r0, =card_number_to_id
    lsl	r1, r4, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_ORD_4089
    cmp	r1, r0
    beq	.L_skip_363
    ldr	r0, =CARD_SHADOW_SPELL
    cmp	r1, r0
    beq	.L_skip_364
    b	.L_F_08013FE4
    .ltorg
.L_skip_363:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    beq	.L_F_08013FE4
    add	r1, r6, #1
    movs	r0, #200
    mul	r1, r0
    ldr	r0, [r7, #4]
    b	.L_skip_369
.L_skip_364:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    beq	.L_F_08013FE4
    ldr	r0, [r7, #4]
    ldr	r4, =0xFFFFFD44
    b	.L_skip_367
    .ltorg
.L_case_4:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	.L_F_08013FE4
    ldr	r0, [r7, #4]
    add	r0, #200
    str	r0, [r7, #4]
    b	.L_F_08013FE4
.L_case_5:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	.L_F_08013FE4
    ldr	r0, [r7, #4]
.L_skip_365:
    add	r0, r0, r3
    str	r0, [r7, #4]
    b	.L_F_08013FE4
.L_case_6:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	.L_F_08013FE4
    add	r0, r6, #1
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
.L_skip_366:
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    sub	r0, r0, r1
    str	r0, [r7, #8]
    b	.L_F_08013FE4
.L_case_7:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	.L_F_08013FE4
    ldr	r0, [r7, #4]
    movs	r4, #150
    lsl	r4, r4, #1
.L_skip_367:
    add	r0, r0, r4
    str	r0, [r7, #4]
    b	.L_F_08013FE4
.L_case_8:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	.L_F_08013FE4
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #1
.L_skip_368:
    add	r0, r0, r1
    str	r0, [r7, #4]
    b	.L_F_08013FE4
.L_case_9:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	.L_F_08013FE4
    ldr	r0, [r7, #4]
    sub	r0, #200
    str	r0, [r7, #4]
    b	.L_F_08013FE4
.L_case_10:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	.L_F_08013FE4
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
.L_skip_369:
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
.L_skip_370:
    add	r0, r0, r1
    str	r0, [r7, #8]
    b	.L_F_08013FE4
.L_case_11:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	.L_F_08013FE4
    ldr	r0, [sp, #44]
    bl	F_080122EC
    ldr	r1, [r7, #4]
    add	r1, r1, r0
    str	r1, [r7, #4]
.L_F_08013FE4:
    mov	r5, r9
    ldr	r4, =PlayerDuelData
    movs	r6, #127
    mov	r9, r6
    ldr	r1, [sp, #44]
    and	r1, r6
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r2, r0, #4
    movs	r0, #128
    mov	r8, r0
    ldr	r0, [sp, #44]
    mov	r1, r8
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r6
    add	r0, r2, r1
    add	r0, r0, r4
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r5, r0
    bge	.L_F_0801401E
    bl	.L_F_08012BD8
.L_F_0801401E:
    movs	r6, #127
    ldr	r4, [sp, #44]
    and	r4, r6
    add	r0, r4, #0
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_371
    bl	.L_F_080152B0
.L_skip_371:
    ldr	r1, =card_number_to_id
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_TOON_DARK_MAGICIAN_GIRL
    cmp	r2, r0
    bne	.L_skip_372
    b	.L_skip_461
.L_skip_372:
    cmp	r2, r0
    ble	.L_skip_373
    b	.L_skip_404
.L_skip_373:
    ldr	r0, =CARD_SATELLITE_CANNON
    cmp	r2, r0
    bne	.L_skip_374
    b	.L_skip_452
.L_skip_374:
    cmp	r2, r0
    bgt	.L_skip_389
    ldr	r0, =CARD_INSECT_SOLDIERS_OF_THE_SKY
    cmp	r2, r0
    bne	.L_skip_375
    bl	.L_F_080149A4
.L_skip_375:
    cmp	r2, r0
    bgt	.L_skip_382
    sub	r0, #110
    cmp	r2, r0
    bne	.L_skip_376
    b	.L_skip_439
.L_skip_376:
    cmp	r2, r0
    bgt	.L_skip_379
    ldr	r0, =CARD_SWAMP_BATTLEGUARD
    cmp	r2, r0
    bne	.L_skip_377
    b	.L_skip_435
.L_skip_377:
    add	r0, #223
    cmp	r2, r0
    bne	.L_skip_378
    b	.L_skip_443
.L_skip_378:
    bl	.L_F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_379:
    ldr	r0, =CARD_HARPIE_S_PET_DRAGON
    cmp	r2, r0
    bne	.L_skip_380
    b	.L_skip_445
.L_skip_380:
    add	r0, #21
    cmp	r2, r0
    bne	.L_skip_381
    b	.L_skip_454
.L_skip_381:
    bl	.L_F_080152B0
    .ltorg
.L_skip_382:
    ldr	r0, =CARD_LAVA_BATTLEGUARD
    cmp	r2, r0
    bne	.L_skip_383
    b	.L_skip_437
.L_skip_383:
    cmp	r2, r0
    bgt	.L_skip_386
    sub	r0, #61
    cmp	r2, r0
    bne	.L_skip_384
    b	.L_skip_456
.L_skip_384:
    add	r0, #23
    cmp	r2, r0
    bne	.L_skip_385
    b	.L_skip_458
.L_skip_385:
    bl	.L_F_080152B0
    .ltorg
.L_skip_386:
    ldr	r0, =CARD_DARK_MAGICIAN_GIRL
    cmp	r2, r0
    bne	.L_skip_387
    b	.L_skip_461
.L_skip_387:
    add	r0, #2
    cmp	r2, r0
    bne	.L_skip_388
    b	.L_skip_467
.L_skip_388:
    bl	.L_F_080152B0
    .ltorg
.L_skip_389:
    ldr	r0, =CARD_SLATE_WARRIOR
    cmp	r2, r0
    bne	.L_skip_390
    b	.L_skip_449
.L_skip_390:
    cmp	r2, r0
    bgt	.L_skip_397
    sub	r0, #54
    cmp	r2, r0
    bne	.L_skip_391
    b	.L_skip_474
.L_skip_391:
    cmp	r2, r0
    bgt	.L_skip_394
    sub	r0, #65
    cmp	r2, r0
    bne	.L_skip_392
    bl	.L_F_080148EC
.L_skip_392:
    add	r0, #7
    cmp	r2, r0
    bne	.L_skip_393
    bl	.L_F_08014950
.L_skip_393:
    bl	.L_F_080152B0
    .ltorg
.L_skip_394:
    ldr	r0, =CARD_LUMINOUS_SOLDIER
    cmp	r2, r0
    bne	.L_skip_395
    bl	.L_F_080149D0
.L_skip_395:
    add	r0, #16
    cmp	r2, r0
    bne	.L_skip_396
    bl	.L_F_080149FA
.L_skip_396:
    bl	.L_F_080152B0
    .ltorg
.L_skip_397:
    ldr	r0, =CARD_THE_ROCK_SPIRIT
    cmp	r2, r0
    bne	.L_skip_398
    bl	.L_F_08014A90
.L_skip_398:
    cmp	r2, r0
    bgt	.L_skip_401
    sub	r0, #158
    cmp	r2, r0
    bne	.L_skip_399
    bl	.L_F_08014A28
.L_skip_399:
    add	r0, #156
    cmp	r2, r0
    bne	.L_skip_400
    bl	.L_F_08014A4A
.L_skip_400:
    bl	.L_F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_401:
    ldr	r0, =CARD_MUDORA
    cmp	r2, r0
    bne	.L_skip_402
    bl	.L_F_08014AD4
.L_skip_402:
    add	r0, #16
    cmp	r2, r0
    bne	.L_skip_403
    bl	.L_F_08014B68
.L_skip_403:
    bl	.L_F_080152B0
    .ltorg
.L_skip_404:
    ldr	r0, =CARD_ULTIMATE_BASEBALL_KID
    cmp	r2, r0
    bne	.L_skip_405
    bl	.L_F_08014E94
.L_skip_405:
    cmp	r2, r0
    bgt	.L_skip_420
    ldr	r0, =CARD_BREAKER_THE_MAGICAL_WARRIOR
    cmp	r2, r0
    bne	.L_skip_406
    bl	.L_F_08014D2C
.L_skip_406:
    cmp	r2, r0
    bgt	.L_skip_413
    sub	r0, #27
    cmp	r2, r0
    bne	.L_skip_407
    b	.L_skip_469
.L_skip_407:
    cmp	r2, r0
    bgt	.L_skip_410
    sub	r0, #175
    cmp	r2, r0
    bne	.L_skip_408
    bl	.L_F_08014C10
.L_skip_408:
    add	r0, #48
    cmp	r2, r0
    bne	.L_skip_409
    b	.L_skip_447
.L_skip_409:
    bl	.L_F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_410:
    ldr	r0, =CARD_AMAZONESS_PALADIN
    cmp	r2, r0
    bne	.L_skip_411
    bl	.L_F_08014C4C
.L_skip_411:
    add	r0, #8
    cmp	r2, r0
    bne	.L_skip_412
    bl	.L_F_08014CF4
.L_skip_412:
    bl	.L_F_080152B0
    .ltorg
.L_skip_413:
    ldr	r0, =CARD_EMES_THE_INFINITY
    cmp	r2, r0
    bne	.L_skip_414
    bl	.L_F_08014DC2
.L_skip_414:
    cmp	r2, r0
    bgt	.L_skip_417
    sub	r0, #230
    cmp	r2, r0
    bne	.L_skip_415
    bl	.L_F_08014D64
.L_skip_415:
    add	r0, #12
    cmp	r2, r0
    bne	.L_skip_416
    bl	.L_F_08014DA4
.L_skip_416:
    bl	.L_F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_417:
    ldr	r0, =CARD_THEBAN_NIGHTMARE
    cmp	r2, r0
    bne	.L_skip_418
    bl	.L_F_08014DFC
.L_skip_418:
    add	r0, #64
    cmp	r2, r0
    bne	.L_skip_419
    bl	.L_F_08014E6C
.L_skip_419:
    bl	.L_F_080152B0
    .ltorg
.L_skip_420:
    ldr	r0, =CARD_RED_EYES_DARKNESS_DRAGON
    cmp	r2, r0
    bne	.L_skip_421
    bl	.L_F_080150BC
.L_skip_421:
    cmp	r2, r0
    bgt	.L_skip_428
    sub	r0, #167
    cmp	r2, r0
    bne	.L_skip_422
    bl	.L_F_08015018
.L_skip_422:
    cmp	r2, r0
    bgt	.L_skip_425
    sub	r0, #10
    cmp	r2, r0
    bne	.L_skip_423
    bl	.L_F_08014F18
.L_skip_423:
    add	r0, #8
    cmp	r2, r0
    bne	.L_skip_424
    bl	.L_F_08014FB8
.L_skip_424:
    bl	.L_F_080152B0
    .ltorg
.L_skip_425:
    ldr	r0, =CARD_RAGING_FLAME_SPRITE
    cmp	r2, r0
    bne	.L_skip_426
    bl	.L_F_0801503C
.L_skip_426:
    add	r0, #53
    cmp	r2, r0
    bne	.L_skip_427
    bl	.L_F_08015078
.L_skip_427:
    bl	.L_F_080152B0
    .ltorg
.L_skip_428:
    ldr	r0, =CARD_STEAMROID
    cmp	r2, r0
    bne	.L_skip_429
    bl	.L_F_08015182
.L_skip_429:
    cmp	r2, r0
    bgt	.L_skip_432
    sub	r0, #68
    cmp	r2, r0
    bne	.L_skip_430
    bl	.L_F_08015078
.L_skip_430:
    add	r0, #21
    cmp	r2, r0
    bne	.L_skip_431
    bl	.L_F_08015140
.L_skip_431:
    bl	.L_F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_432:
    ldr	r0, =CARD_CYBERNETIC_CYCLOPEAN
    cmp	r2, r0
    bne	.L_skip_433
    bl	.L_F_080151C4
.L_skip_433:
    add	r0, #52
    cmp	r2, r0
    bne	.L_skip_434
    bl	.L_F_08015200
.L_skip_434:
    bl	.L_F_080152B0
    .ltorg
.L_skip_435:
    movs	r2, #1
    ldr	r0, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_436
    bl	.L_F_080152B0
.L_skip_436:
    ldr	r0, =0x000011D0
    ldr	r3, [sp, #56]
    lsl	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r4, r0, #0
    lsl	r0, r4, #5
    sub	r0, r0, r4
    lsl	r0, r0, #2
    add	r0, r0, r4
    lsl	r0, r0, #2
    bl	.L_F_0801517A
    .ltorg
.L_skip_437:
    movs	r2, #1
    ldr	r0, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_438
    bl	.L_F_080152B0
.L_skip_438:
    ldr	r0, =0x00000FB2
    ldr	r4, [sp, #56]
    lsl	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r4, r0, #0
    lsl	r0, r4, #5
    sub	r0, r0, r4
    lsl	r0, r0, #2
    add	r0, r0, r4
    lsl	r0, r0, #2
    bl	.L_F_0801517A
    .ltorg
.L_skip_439:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_440
    bl	.L_F_080152B0
.L_skip_440:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    ldr	r0, [sp, #56]
    add	r2, r0, #0
    mul	r2, r3
    ldr	r4, =PlayerDuelData
    add	r1, r2, r4
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip_441
    bl	.L_F_080152B0
.L_skip_441:
    ldr	r5, =card_stats
    mov	r9, r5
    mov	r8, r3
    add	r5, r1, #0
    ldr	r1, =UnkRam_02024B74 - PlayerDuelData
    add	r0, r4, r1
    add	r3, r2, r0
.L_loop_9:
    ldrb	r2, [r3, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r9
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_442
    ldr	r0, [r7, #4]
    add	r0, #100
    str	r0, [r7, #4]
.L_skip_442:
    add	r3, #1
    add	r6, #1
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_9
    bl	.L_F_080152B0
    .ltorg
.L_skip_443:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_444
    bl	.L_F_080152B0
.L_skip_444:
    movs	r0, #0
    movs	r1, #13
    bl	F_08010D64
    movs	r4, #100
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    movs	r0, #1
    movs	r1, #13
    bl	F_08010D64
    add	r1, r0, #0
    mul	r1, r4
    bl	.L_F_080152AA
.L_skip_445:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_446
    bl	.L_F_080152B0
.L_skip_446:
    ldr	r0, =CARD_HARPIE_LADY
    movs	r6, #14
    str	r6, [sp, #0]
    movs	r5, #0
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r4, r0, #0
    ldr	r0, =CARD_CYBER_HARPIE_LADY
    str	r6, [sp, #0]
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    mov	sl, r0
    ldr	r0, =CARD_HARPIE_LADY_1
    str	r6, [sp, #0]
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    mov	r9, r0
    ldr	r0, =CARD_HARPIE_LADY_2
    str	r6, [sp, #0]
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    mov	r8, r0
    ldr	r0, =CARD_HARPIE_LADY_3
    str	r6, [sp, #0]
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r4, sl
    add	r4, r9
    add	r4, r8
    add	r4, r4, r0
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    b	.L_skip_460
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_447:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_448
    bl	.L_F_080152B0
.L_skip_448:
    ldr	r0, [sp, #56]
    movs	r1, #1
    ldr	r2, [sp, #44]
    bl	F_08010CDC
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    bl	.L_F_080152A8
.L_skip_449:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_450
    bl	.L_F_080152B0
.L_skip_450:
    ldr	r0, [sp, #44]
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_451
    bl	.L_F_080152B0
.L_skip_451:
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
    b	.L_skip_460
.L_skip_452:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_453
    bl	.L_F_080152B0
.L_skip_453:
    ldr	r3, =PlayerDuelData
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r0, #128
    ldr	r2, [sp, #44]
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #58
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #5
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    bl	.L_F_08015178
    .ltorg
.L_skip_454:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_455
    bl	.L_F_080152B0
.L_skip_455:
    movs	r0, #0
    movs	r1, #7
    bl	F_08010D64
    movs	r4, #100
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    movs	r0, #1
    movs	r1, #7
    bl	F_08010D64
    add	r1, r0, #0
    mul	r1, r4
    bl	.L_F_080152AA
.L_skip_456:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_457
    bl	.L_F_080152B0
.L_skip_457:
    ldr	r5, [sp, #52]
    lsl	r0, r5, #5
    sub	r0, r0, r5
    lsl	r0, r0, #2
    add	r0, r0, r5
    lsl	r0, r0, #2
    bl	.L_F_0801517A
.L_skip_458:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_459
    bl	.L_F_080152B0
.L_skip_459:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    ldr	r2, [sp, #56]
    add	r4, r2, #0
    mul	r4, r0
    add	r4, r4, r1
    ldrb	r3, [r4, #27]
    lsr	r1, r3, #7
    movs	r3, #63
    add	r0, r3, #0
    ldrb	r5, [r4, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r2, r1, #4
    sub	r2, r2, r1
    lsl	r2, r2, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r2
    str	r0, [r7, #4]
    ldrb	r6, [r4, #27]
    lsr	r0, r6, #7
    ldrb	r4, [r4, #28]
    and	r3, r4
    lsl	r3, r3, #1
    orr	r3, r0
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #2
.L_skip_460:
    ldr	r0, [r7, #8]
    add	r0, r0, r1
    str	r0, [r7, #8]
    bl	.L_F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_461:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_462
    bl	.L_F_080152B0
.L_skip_462:
    movs	r5, #0
.L_loop_10:
    movs	r6, #0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    add	r1, r5, #0
    mul	r1, r2
    ldr	r3, =PlayerDuelData
    add	r0, r1, r3
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r4, r5, #1
    mov	r9, r4
    cmp	r6, r0
    bge	.L_skip_466
    mov	r8, r2
    ldr	r0, =UnkRam_02024B74 - PlayerDuelData
    add	r0, r0, r3
    mov	ip, r0
    ldr	r4, =0x00001278
    add	r1, r1, r3
    mov	sl, r1
.L_loop_11:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    add	r0, ip
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    cmp	r1, r4
    beq	.L_skip_464
    cmp	r1, r4
    bgt	.L_skip_463
    ldr	r0, =CARD_DARK_MAGICIAN
    cmp	r1, r0
    beq	.L_skip_464
    b	.L_skip_465
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_463:
    ldr	r0, =CARD_ORD_5165
    cmp	r1, r0
    bne	.L_skip_465
.L_skip_464:
    ldr	r0, [r7, #4]
    movs	r2, #150
    lsl	r2, r2, #1
    add	r0, r0, r2
    str	r0, [r7, #4]
.L_skip_465:
    add	r6, #1
    mov	r1, sl
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_11
.L_skip_466:
    mov	r5, r9
    cmp	r5, #1
    ble	.L_loop_10
    bl	.L_F_080152B0
    .ltorg
.L_skip_467:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_468
    bl	.L_F_080152B0
.L_skip_468:
    movs	r0, #0
    movs	r1, #10
    bl	F_08010D64
    movs	r4, #200
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    movs	r0, #1
    movs	r1, #10
    bl	F_08010D64
    add	r1, r0, #0
    mul	r1, r4
    bl	.L_F_080152AA
.L_skip_469:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_470
    bl	.L_F_080152B0
.L_skip_470:
    movs	r5, #0
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	sl, r4
.L_loop_12:
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    mov	r3, sl
    mov	r0, sl
    mul	r0, r5
    add	r0, r0, r4
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r1, r5, #1
    mov	r9, r1
    cmp	r6, r0
    bge	.L_skip_472
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r5, #0
    mul	r2, r0
    mov	r8, r2
    ldr	r0, =card_stats
    mov	ip, r0
    add	r1, r4, #0
    ldr	r2, =0x00002924
    add	r0, r1, r2
    add	r8, r0
.L_loop_13:
    mov	r0, r8
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_471
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r0, r4
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, ip
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #1
    bne	.L_skip_471
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_471:
    movs	r2, #1
    add	r8, r2
    add	r6, #1
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r0, r5, #0
    mul	r0, r3
    add	r0, r0, r4
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_13
.L_skip_472:
    movs	r0, #11
    add	r1, r5, #0
    mul	r1, r0
    ldr	r3, =PlayerDuelData
    ldr	r4, =TargetSelect - PlayerDuelData
    add	r0, r3, r4
    add	r3, r1, r0
    movs	r6, #4
.L_loop_14:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_473
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r5, sl
    mul	r5, r1
    add	r1, r5, #0
    add	r0, r0, r1
    ldr	r2, =PlayerDuelData
    add	r1, r0, r2
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #1
    bne	.L_skip_473
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_473
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
.L_skip_473:
    add	r3, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop_14
    mov	r5, r9
    cmp	r5, #1
    ble	.L_loop_12
    bl	.L_F_080152B0
    .ltorg
.L_skip_474:
    movs	r1, #1
    ldr	r0, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_475
    bl	.L_F_080152B0
.L_skip_475:
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    ldr	r0, [sp, #56]
    sub	r2, r1, r0
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r1, r2, #0
    mul	r1, r4
    add	r0, r1, r6
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_skip_477
    mov	r8, r2
    ldr	r2, =card_stats
    mov	r9, r2
    ldr	r3, =UnkRam_02024B74 - PlayerDuelData
    add	r0, r6, r3
    add	r3, r1, r0
.L_loop_15:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_476
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r4
    add	r0, r0, r1
    add	r0, r0, r6
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, r9
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #1
    bne	.L_skip_476
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
.L_skip_476:
    add	r3, #1
    add	r5, #1
    ldr	r6, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r0, r0, r6
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_15
.L_skip_477:
    movs	r5, #0
    ldr	r2, =PlayerDuelData
    movs	r0, #1
    ldr	r6, [sp, #56]
    sub	r0, r0, r6
    movs	r1, #11
    mul	r0, r1
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r2, r2, r1
    add	r3, r0, r2
.L_loop_16:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_478
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #1
    bne	.L_skip_478
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_478
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
.L_skip_478:
    add	r3, #1
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_16
    bl	.L_F_080152B0
    .ltorg
.L_F_080148EC:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_479
    bl	.L_F_080152B0
.L_skip_479:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    ldr	r6, [sp, #56]
    add	r3, r6, #0
    mul	r3, r0
    add	r3, r3, r1
    ldrb	r1, [r3, #27]
    lsr	r0, r1, #7
    movs	r2, #63
    add	r1, r2, #0
    ldrb	r4, [r3, #28]
    and	r1, r4
    lsl	r1, r1, #1
    orr	r1, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r1
    lsl	r0, r0, #4
    ldr	r1, [r7, #4]
    sub	r1, r1, r0
    str	r1, [r7, #4]
    ldrb	r5, [r3, #27]
    lsr	r0, r5, #7
    ldrb	r3, [r3, #28]
    and	r2, r3
    lsl	r2, r2, #1
    orr	r2, r0
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r0, r0, r2
    lsl	r0, r0, #4
    ldr	r1, [r7, #8]
    sub	r1, r1, r0
    str	r1, [r7, #8]
    bl	.L_F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08014950:
    movs	r2, #1
    ldr	r0, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_480
    bl	.L_F_080152B0
.L_skip_480:
    movs	r3, #0
    movs	r5, #0
    ldr	r1, =PlayerDuelData
    ldr	r6, [sp, #56]
    sub	r2, r2, r6
    movs	r0, #11
    mul	r0, r2
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r1, r2
    add	r2, r0, r1
.L_loop_17:
    ldrb	r0, [r2, #0]
    cmp	r0, #255
    beq	.L_skip_481
    movs	r3, #1
.L_skip_481:
    add	r2, #1
    add	r5, #1
    cmp	r5, #4
    bgt	.L_skip_482
    cmp	r3, #0
    beq	.L_loop_17
.L_skip_482:
    cmp	r3, #0
    bne	.L_skip_483
    bl	.L_F_080152B0
.L_skip_483:
    ldr	r0, [r7, #4]
    ldr	r3, =0xFFFFFC18
    add	r0, r0, r3
    bl	.L_F_080152AE
    .ltorg
.L_F_080149A4:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_484
    bl	.L_F_080152B0
.L_skip_484:
    ldr	r0, [sp, #44]
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_485
    bl	.L_F_080152B0
.L_skip_485:
    ldr	r0, [r7, #4]
    movs	r5, #250
    lsl	r5, r5, #2
    add	r0, r0, r5
    bl	.L_F_080152AE
.L_F_080149D0:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_486
    bl	.L_F_080152B0
.L_skip_486:
    ldr	r0, [sp, #44]
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_487
    bl	.L_F_080152B0
.L_skip_487:
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #1
    bl	.L_F_080152AC
.L_F_080149FA:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_488
    bl	.L_F_080152B0
.L_skip_488:
    ldr	r0, [sp, #44]
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_489
    bl	.L_F_080152B0
.L_skip_489:
    ldr	r0, [r7, #4]
    ldr	r3, =0x00000BB8
    add	r0, r0, r3
    bl	.L_F_080152AE
    .ltorg
.L_F_08014A28:
    movs	r1, #1
    ldr	r0, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_490
    bl	.L_F_080152B0
.L_skip_490:
    ldr	r4, [sp, #56]
    sub	r0, r1, r4
    bl	F_08010BEC
    movs	r1, #200
    mul	r1, r0
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    bl	.L_F_080152AE
.L_F_08014A4A:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_491
    bl	.L_F_080152B0
.L_skip_491:
    ldr	r0, =PlayerDuelData
    ldr	r6, =UnkRam_0202787E - PlayerDuelData
    add	r0, r0, r6
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    ldr	r2, [sp, #56]
    cmp	r2, r0
    beq	.L_skip_492
    bl	.L_F_080152B0
.L_skip_492:
    movs	r0, #28
    and	r0, r1
    cmp	r0, #12
    beq	.L_skip_493
    bl	.L_F_080152B0
.L_skip_493:
    ldr	r0, [r7, #4]
    movs	r3, #150
    lsl	r3, r3, #1
    add	r0, r0, r3
    bl	.L_F_080152AE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08014A90:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_494
    bl	.L_F_080152B0
.L_skip_494:
    ldr	r0, =PlayerDuelData
    ldr	r5, =UnkRam_0202787E - PlayerDuelData
    add	r0, r0, r5
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    ldr	r6, [sp, #56]
    cmp	r6, r0
    bne	.L_skip_495
    bl	.L_F_080152B0
.L_skip_495:
    movs	r0, #28
    and	r0, r1
    cmp	r0, #12
    beq	.L_skip_496
    bl	.L_F_080152B0
.L_skip_496:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	.L_F_080152AC
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08014AD4:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_497
    bl	.L_F_080152B0
.L_skip_497:
    movs	r5, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    ldr	r4, [sp, #56]
    add	r2, r4, #0
    mul	r2, r3
    ldr	r6, =PlayerDuelData
    add	r1, r2, r6
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_skip_498
    b	.L_F_080152B0
.L_skip_498:
    ldr	r0, =card_stats
    mov	r9, r0
    add	r4, r6, #0
    mov	r8, r3
    add	r6, r1, #0
    ldr	r1, =0x00002924
    add	r0, r4, r1
    add	r3, r2, r0
.L_loop_18:
    ldrb	r2, [r3, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r9
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #17
    bne	.L_skip_499
    ldr	r0, [r7, #4]
    add	r0, #200
    str	r0, [r7, #4]
.L_skip_499:
    add	r3, #1
    add	r5, #1
    ldr	r0, [r6, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_18
    b	.L_F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08014B68:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_500
    b	.L_F_080152B0
.L_skip_500:
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r0, r0, #4
    movs	r5, #128
    ldr	r1, [sp, #44]
    and	r1, r5
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r4
    add	r0, r0, r1
    ldr	r1, =PlayerDuelData
    add	r0, r0, r1
    add	r0, #60
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    bne	.L_skip_501
    b	.L_F_080152B0
.L_skip_501:
    add	r2, r3, #0
    and	r2, r6
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_502
    b	.L_F_080152B0
.L_skip_502:
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    add	r0, r3, #0
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r4, r6, #0
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip_503
    b	.L_F_080152B0
.L_skip_503:
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_504
    b	.L_F_080152B0
.L_skip_504:
    add	r0, r3, #0
    add	r1, sp, #8
    movs	r2, #3
    bl	F_08012460
    ldr	r1, [sp, #12]
    str	r1, [r7, #4]
    ldr	r0, [sp, #16]
    str	r0, [r7, #8]
    cmp	r1, #0
    bge	.L_skip_505
    str	r4, [r7, #4]
.L_skip_505:
    ldr	r0, [r7, #8]
    cmp	r0, #0
    blt	.L_skip_506
    bl	.L_F_08015980
.L_skip_506:
    str	r4, [r7, #8]
    bl	.L_F_08015980
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08014C10:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_507
    b	.L_F_080152B0
.L_skip_507:
    ldr	r3, =PlayerDuelData
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r0, #128
    ldr	r4, [sp, #44]
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #58
    movs	r0, #175
    lsl	r0, r0, #2
    ldrb	r1, [r1, #0]
    mul	r1, r0
    b	.L_F_080152AA
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08014C4C:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_508
    b	.L_F_080152B0
.L_skip_508:
    ldr	r0, =PlayerDuelData
    add	r4, r1, #0
    movs	r1, #11
    ldr	r6, [sp, #56]
    mul	r1, r6
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r0, r0, r2
    add	r3, r1, r0
    movs	r5, #4
.L_loop_19:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_511
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r6, =PlayerDuelData
    add	r1, r1, r6
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_511
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000014AB
    cmp	r1, r0
    beq	.L_skip_510
    cmp	r1, r0
    bgt	.L_skip_509
    sub	r0, #96
    cmp	r1, r0
    beq	.L_skip_510
    add	r0, #89
    cmp	r1, r0
    beq	.L_skip_510
    b	.L_skip_511
    .ltorg
.L_skip_509:
    ldr	r0, =CARD_AMAZONESS_FIGHTER
    cmp	r1, r0
    beq	.L_skip_510
    cmp	r1, r0
    blt	.L_skip_511
    ldr	r0, =0x0000160F
    cmp	r1, r0
    bgt	.L_skip_511
    sub	r0, #2
    cmp	r1, r0
    blt	.L_skip_511
.L_skip_510:
    ldr	r0, [r7, #4]
    add	r0, #100
    str	r0, [r7, #4]
.L_skip_511:
    add	r3, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_19
    b	.L_F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08014CF4:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_512
    b	.L_F_080152B0
.L_skip_512:
    ldr	r3, =PlayerDuelData
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r0, #128
    ldr	r2, [sp, #44]
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #59
    movs	r0, #200
    ldrb	r1, [r1, #0]
    mul	r1, r0
    b	.L_F_080152AA
    .ltorg
.L_F_08014D2C:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_513
    b	.L_F_080152B0
.L_skip_513:
    ldr	r3, =PlayerDuelData
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r0, #128
    ldr	r4, [sp, #44]
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #59
    ldrb	r5, [r1, #0]
    lsl	r0, r5, #2
    add	r0, r0, r5
    b	.L_skip_550
    .ltorg
.L_F_08014D64:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_514
    b	.L_F_080152B0
.L_skip_514:
    ldr	r3, =PlayerDuelData
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r0, #128
    ldr	r2, [sp, #44]
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #58
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #5
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    lsl	r0, r0, #2
    b	.L_F_0801517A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08014DA4:
    movs	r1, #1
    ldr	r0, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_515
    b	.L_F_080152B0
.L_skip_515:
    ldr	r3, [sp, #56]
    sub	r0, r1, r3
    bl	F_08010BEC
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    b	.L_F_080152A8
.L_F_08014DC2:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_516
    b	.L_F_080152B0
.L_skip_516:
    ldr	r3, =PlayerDuelData
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r0, #128
    ldr	r6, [sp, #44]
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #58
    movs	r0, #175
    lsl	r0, r0, #2
    ldrb	r1, [r1, #0]
    mul	r1, r0
    b	.L_F_080152AA
    .ltorg
.L_F_08014DFC:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_517
    b	.L_F_080152B0
.L_skip_517:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    ldr	r2, [sp, #56]
    add	r1, r2, #0
    mul	r1, r0
    ldr	r3, =PlayerDuelData
    add	r1, r1, r3
    ldrb	r4, [r1, #27]
    lsr	r2, r4, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip_518
    b	.L_F_080152B0
.L_skip_518:
    movs	r2, #1
    movs	r5, #5
    movs	r0, #11
    ldr	r6, [sp, #56]
    mul	r0, r6
    add	r0, r3, r0
    ldr	r3, =0x00005615
    add	r1, r0, r3
.L_loop_20:
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_519
    movs	r2, #0
.L_skip_519:
    add	r1, #1
    add	r5, #1
    cmp	r5, #9
    bgt	.L_skip_520
    cmp	r2, #0
    bne	.L_loop_20
.L_skip_520:
    cmp	r2, #0
    bne	.L_skip_521
    b	.L_F_080152B0
.L_skip_521:
    ldr	r0, [r7, #4]
    ldr	r4, =0x000005DC
    add	r0, r0, r4
    b	.L_F_080152AE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08014E6C:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_522
    b	.L_F_080152B0
.L_skip_522:
    ldr	r0, [sp, #44]
    movs	r1, #19
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_523
    b	.L_F_080152B0
.L_skip_523:
    ldr	r0, [r7, #4]
    ldr	r6, =0x00000BB8
    add	r0, r0, r6
    b	.L_F_080152AE
    .ltorg
.L_F_08014E94:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_524
    b	.L_F_080152B0
.L_skip_524:
    movs	r5, #0
    ldr	r2, =PlayerDuelData
    mov	r8, r2
    movs	r3, #11
    mov	sl, r3
.L_loop_21:
    movs	r6, #0
    add	r4, r5, #1
    mov	r9, r4
    mov	r4, sl
    mul	r4, r5
.L_loop_22:
    add	r0, r6, r4
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_525
    ldr	r5, [sp, #44]
    cmp	r3, r5
    beq	.L_skip_525
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r8
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_525
    add	r0, r3, #0
    movs	r1, #4
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_525
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #2
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_525:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop_22
    mov	r5, r9
    cmp	r5, #1
    ble	.L_loop_21
    b	.L_F_080152B0
    .ltorg
.L_F_08014F18:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_526
    b	.L_F_080152B0
.L_skip_526:
    movs	r4, #0
    movs	r5, #0
.L_loop_23:
    movs	r6, #0
    add	r3, r5, #1
    mov	r9, r3
    cmp	r4, #0
    bne	.L_skip_528
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    movs	r0, #11
    mul	r5, r0
.L_loop_24:
    add	r0, r6, r5
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_527
    ldr	r1, [sp, #44]
    cmp	r3, r1
    beq	.L_skip_527
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r8
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_527
    add	r0, r3, #0
    movs	r1, #4
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_527
    add	r4, #1
.L_skip_527:
    add	r6, #1
    cmp	r6, #9
    bgt	.L_skip_528
    cmp	r4, #0
    beq	.L_loop_24
.L_skip_528:
    mov	r5, r9
    cmp	r5, #1
    bgt	.L_skip_529
    cmp	r4, #0
    beq	.L_loop_23
.L_skip_529:
    movs	r0, #224
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #128
    bne	.L_skip_530
    add	r4, #1
.L_skip_530:
    cmp	r4, #0
    bgt	.L_skip_531
    b	.L_F_080152B0
.L_skip_531:
    ldr	r0, [r7, #4]
    movs	r3, #250
    lsl	r3, r3, #1
    add	r0, r0, r3
    b	.L_F_080152AE
    .ltorg
.L_F_08014FB8:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_532
    b	.L_F_080152B0
.L_skip_532:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    ldr	r5, [sp, #56]
    add	r3, r5, #0
    mul	r3, r0
    add	r3, r3, r1
    ldrb	r6, [r3, #27]
    lsr	r0, r6, #7
    movs	r2, #63
    add	r1, r2, #0
    ldrb	r4, [r3, #28]
    and	r1, r4
    lsl	r1, r1, #1
    orr	r1, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r1
    lsl	r0, r0, #4
    ldr	r1, [r7, #4]
    add	r1, r1, r0
    str	r1, [r7, #4]
    ldrb	r5, [r3, #27]
    lsr	r0, r5, #7
    ldrb	r3, [r3, #28]
    and	r2, r3
    lsl	r2, r2, #1
    orr	r2, r0
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r0, r0, r2
    lsl	r0, r0, #4
    ldr	r1, [r7, #8]
    add	r1, r1, r0
    str	r1, [r7, #8]
    b	.L_F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08015018:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_533
    b	.L_F_080152B0
.L_skip_533:
    ldr	r0, [sp, #44]
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_534
    b	.L_F_080152B0
.L_skip_534:
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #2
    b	.L_F_080152AC
.L_F_0801503C:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_535
    b	.L_F_080152B0
.L_skip_535:
    ldr	r3, =PlayerDuelData
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r0, #128
    ldr	r4, [sp, #44]
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #58
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #5
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    b	.L_F_08015178
    .ltorg
.L_F_08015078:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_536
    b	.L_F_080152B0
.L_skip_536:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    ldr	r6, [sp, #44]
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #58
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #5
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    lsl	r0, r0, #2
    b	.L_F_0801517A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_080150BC:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_537
    b	.L_F_080152B0
.L_skip_537:
    movs	r5, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    ldr	r4, [sp, #56]
    add	r2, r4, #0
    mul	r2, r3
    ldr	r6, =PlayerDuelData
    add	r1, r2, r6
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_skip_538
    b	.L_F_080152B0
.L_skip_538:
    add	r4, r6, #0
    mov	r8, r3
    add	r6, r1, #0
    ldr	r1, =0x00002924
    add	r0, r4, r1
    add	r3, r2, r0
.L_loop_25:
    ldrb	r2, [r3, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #1
    bne	.L_skip_539
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_539:
    add	r3, #1
    add	r5, #1
    ldr	r0, [r6, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_25
    b	.L_F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08015140:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_540
    b	.L_F_080152B0
.L_skip_540:
    ldr	r0, [sp, #56]
    add	r1, r2, #0
    bl	F_08011B30
    add	r2, r0, #0
    cmp	r2, #0
    bge	.L_skip_541
    lsl	r0, r2, #5
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r2
    lsl	r0, r0, #3
    ldr	r1, [r7, #8]
    sub	r1, r1, r0
    str	r1, [r7, #8]
.L_skip_541:
    cmp	r2, #0
    bgt	.L_skip_542
    b	.L_F_080152B0
.L_skip_542:
    lsl	r0, r2, #5
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r2
.L_F_08015178:
    lsl	r0, r0, #3
.L_F_0801517A:
    ldr	r1, [r7, #4]
    add	r1, r1, r0
    str	r1, [r7, #4]
    b	.L_F_080152B0
.L_F_08015182:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_543
    b	.L_F_080152B0
.L_skip_543:
    ldr	r0, [sp, #44]
    movs	r1, #27
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_544
    ldr	r0, [r7, #4]
    movs	r5, #250
    lsl	r5, r5, #1
    add	r0, r0, r5
    str	r0, [r7, #4]
.L_skip_544:
    ldr	r0, [sp, #44]
    movs	r1, #28
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_545
    b	.L_F_080152B0
.L_skip_545:
    ldr	r0, [r7, #4]
    ldr	r6, =0xFFFFFE0C
    add	r0, r0, r6
    b	.L_F_080152AE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_080151C4:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    beq	.L_F_080152B0
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    ldr	r3, [sp, #56]
    add	r1, r3, #0
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r4, [r1, #27]
    lsr	r2, r4, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_F_080152B0
    ldr	r0, [r7, #4]
    movs	r5, #250
    lsl	r5, r5, #2
    add	r0, r0, r5
    b	.L_F_080152AE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08015200:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    beq	.L_F_080152B0
    movs	r3, #0
    movs	r5, #0
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    ldr	r2, [sp, #56]
    add	r0, r2, #0
    mul	r0, r4
    ldr	r6, =PlayerDuelData
    add	r0, r0, r6
    ldr	r0, [r0, #28]
    lsl	r2, r0, #12
    lsr	r0, r2, #25
    cmp	r3, r0
    bge	.L_skip_549
    mov	sl, r1
    ldr	r0, =UnkRam_02024B74 - PlayerDuelData
    add	r0, r0, r6
    mov	r9, r0
    mov	r8, r2
.L_loop_26:
    ldr	r1, [sp, #56]
    add	r0, r1, #0
    mul	r0, r4
    add	r0, r5, r0
    add	r0, r9
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bgt	.L_skip_546
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_547
    sub	r0, #31
    cmp	r1, r0
    bgt	.L_skip_548
    sub	r0, #3
    cmp	r1, r0
    blt	.L_skip_548
    b	.L_skip_547
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_546:
    ldr	r0, =CARD_ELEMENTAL_HERO_BUBBLEMAN
    cmp	r1, r0
    beq	.L_skip_547
    add	r0, #74
    cmp	r1, r0
    bne	.L_skip_548
.L_skip_547:
    add	r3, #1
.L_skip_548:
    add	r5, #1
    mov	r2, r8
    lsr	r0, r2, #25
    cmp	r5, r0
    blt	.L_loop_26
.L_skip_549:
    lsl	r0, r3, #2
    add	r0, r0, r3
.L_skip_550:
    lsl	r1, r0, #4
    sub	r1, r1, r0
.L_F_080152A8:
    lsl	r1, r1, #2
.L_F_080152AA:
    ldr	r0, [r7, #4]
.L_F_080152AC:
    add	r0, r0, r1
.L_F_080152AE:
    str	r0, [r7, #4]
.L_F_080152B0:
    ldrb	r3, [r7, #2]
    lsl	r0, r3, #27
    lsr	r0, r0, #27
    cmp	r0, #13
    beq	.L_skip_554
    cmp	r0, #13
    bgt	.L_skip_551
    cmp	r0, #7
    beq	.L_skip_552
    b	.L_skip_557
    .ltorg
.L_skip_551:
    cmp	r0, #15
    beq	.L_skip_555
    b	.L_skip_557
.L_skip_552:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_557
    ldr	r1, =0x0000191C
    ldr	r0, [sp, #56]
    bl	F_08011B30
    add	r2, r0, #0
    cmp	r2, #0
    bge	.L_skip_553
    lsl	r0, r2, #5
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r2
    lsl	r0, r0, #2
    ldr	r1, [r7, #8]
    sub	r1, r1, r0
    str	r1, [r7, #8]
.L_skip_553:
    cmp	r2, #0
    ble	.L_skip_557
    lsl	r0, r2, #5
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r2
    lsl	r0, r0, #2
    ldr	r1, [r7, #4]
    add	r1, r1, r0
    str	r1, [r7, #4]
    b	.L_skip_557
    .ltorg
.L_skip_554:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_557
    movs	r0, #157
    lsl	r0, r0, #5
    movs	r2, #1
    ldr	r6, [sp, #56]
    lsl	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #10
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    add	r0, r0, r1
    str	r0, [r7, #8]
    b	.L_skip_557
.L_skip_555:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_556
    b	.L_skip_564
.L_skip_556:
    ldr	r4, =0x000014CF
    movs	r0, #0
    add	r1, r4, #0
    movs	r2, #255
    bl	F_08010C78
    add	r5, r0, #0
    movs	r0, #1
    add	r1, r4, #0
    movs	r2, #255
    bl	F_08010C78
    add	r4, r5, r0
    cmp	r4, #0
    ble	.L_skip_557
    movs	r0, #0
    movs	r1, #15
    bl	F_08010D64
    movs	r1, #200
    mul	r4, r1
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    movs	r0, #1
    movs	r1, #15
    bl	F_08010D64
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    movs	r0, #0
    movs	r1, #18
    bl	F_08010D64
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    movs	r0, #1
    movs	r1, #18
    bl	F_08010D64
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_557:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_558
    b	.L_skip_564
.L_skip_558:
    add	r0, r7, #0
    movs	r1, #1
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_559
    ldr	r0, =CARD_HOSHININGEN
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #0
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =CARD_WITCH_S_APPRENTICE
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_559:
    add	r0, r7, #0
    movs	r1, #2
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_560
    ldr	r0, =CARD_HOSHININGEN
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #0
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =CARD_WITCH_S_APPRENTICE
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_560:
    add	r0, r7, #0
    movs	r1, #3
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_561
    ldr	r0, =CARD_STAR_BOY
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #0
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =CARD_LITTLE_CHIMERA
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =CARD_LIGHTNING_BLADE
    movs	r1, #131
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_561:
    add	r0, r7, #0
    movs	r1, #4
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_562
    ldr	r0, =CARD_STAR_BOY
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #0
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =CARD_LITTLE_CHIMERA
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_562:
    add	r0, r7, #0
    movs	r1, #5
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_563
    ldr	r0, =CARD_MILUS_RADIANT
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #0
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =CARD_BLADEFLY
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_563:
    add	r0, r7, #0
    movs	r1, #6
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_564
    ldr	r0, =CARD_MILUS_RADIANT
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #0
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =CARD_BLADEFLY
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, =CARD_HARPIE_LADY_1
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r2, r1, #4
    sub	r2, r2, r1
    lsl	r2, r2, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r2
    str	r0, [r7, #4]
.L_skip_564:
    bl	F_08011228
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r1, r2, #0
    ldr	r0, =CARD_MOLTEN_DESTRUCTION
    cmp	r2, r0
    bne	.L_skip_565
    b	.L_skip_581
.L_skip_565:
    cmp	r2, r0
    bgt	.L_skip_569
    sub	r0, #35
    cmp	r2, r0
    beq	.L_skip_575
    cmp	r2, r0
    bgt	.L_skip_568
    ldr	r0, =CARD_YAMI
    cmp	r2, r0
    ble	.L_skip_566
    b	.L_skip_588
.L_skip_566:
    sub	r0, #5
    cmp	r2, r0
    bge	.L_skip_567
    b	.L_skip_588
.L_skip_567:
    ldr	r4, =table_17D621C
    ldrb	r3, [r7, #2]
    lsl	r1, r3, #27
    lsr	r0, r1, #26
    ldr	r5, =0xFFFFEF10
    add	r2, r2, r5
    lsl	r3, r2, #1
    add	r3, r3, r2
    lsl	r3, r3, #4
    add	r0, r0, r3
    add	r0, r0, r4
    movs	r6, #0
    ldrsh	r2, [r0, r6]
    ldr	r0, [r7, #4]
    add	r0, r0, r2
    str	r0, [r7, #4]
    lsr	r1, r1, #26
    add	r1, r1, r3
    add	r1, r1, r4
    movs	r0, #0
    ldrsh	r1, [r1, r0]
    ldr	r0, [r7, #8]
    add	r0, r0, r1
    b	.L_skip_587
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_568:
    ldr	r0, =CARD_GAIA_POWER
    cmp	r2, r0
    beq	.L_skip_577
    add	r0, #1
    cmp	r2, r0
    beq	.L_skip_579
    b	.L_skip_588
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_569:
    ldr	r0, =CARD_MYSTIC_PLASMA_ZONE
    cmp	r2, r0
    bne	.L_skip_570
    b	.L_skip_584
.L_skip_570:
    cmp	r2, r0
    bgt	.L_skip_572
    sub	r0, #2
    cmp	r2, r0
    beq	.L_skip_582
    add	r0, #1
    cmp	r2, r0
    bne	.L_skip_571
    b	.L_skip_583
.L_skip_571:
    b	.L_skip_588
    .ltorg
.L_skip_572:
    ldr	r0, =CARD_A_LEGENDARY_OCEAN
    cmp	r1, r0
    bne	.L_skip_573
    b	.L_skip_585
.L_skip_573:
    ldr	r0, =CARD_HARPIES_HUNTING_GROUND
    cmp	r1, r0
    bne	.L_skip_574
    b	.L_skip_586
.L_skip_574:
    b	.L_skip_588
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_575:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    ldr	r1, [sp, #44]
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    ldr	r2, [sp, #44]
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_576
    b	.L_skip_588
.L_skip_576:
    ldr	r0, [r7, #8]
    movs	r3, #250
    lsl	r3, r3, #1
    add	r0, r0, r3
    b	.L_skip_587
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_577:
    add	r0, r7, #0
    movs	r1, #5
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_578
    b	.L_skip_588
.L_skip_578:
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r5, =0xFFFFFE70
    add	r0, r0, r5
    b	.L_skip_587
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_579:
    add	r0, r7, #0
    movs	r1, #3
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_580
    b	.L_skip_588
.L_skip_580:
    ldr	r0, [r7, #4]
    movs	r6, #250
    lsl	r6, r6, #1
    add	r0, r0, r6
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r1, =0xFFFFFE70
    add	r0, r0, r1
    b	.L_skip_587
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_581:
    add	r0, r7, #0
    movs	r1, #4
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_588
    ldr	r0, [r7, #4]
    movs	r2, #250
    lsl	r2, r2, #1
    add	r0, r0, r2
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r3, =0xFFFFFE70
    add	r0, r0, r3
    b	.L_skip_587
    .ltorg
.L_skip_582:
    add	r0, r7, #0
    movs	r1, #6
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_588
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r5, =0xFFFFFE70
    add	r0, r0, r5
    b	.L_skip_587
    .ltorg
.L_skip_583:
    add	r0, r7, #0
    movs	r1, #1
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_588
    ldr	r0, [r7, #4]
    movs	r6, #250
    lsl	r6, r6, #1
    add	r0, r0, r6
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r1, =0xFFFFFE70
    add	r0, r0, r1
    b	.L_skip_587
    .ltorg
.L_skip_584:
    add	r0, r7, #0
    movs	r1, #2
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_588
    ldr	r0, [r7, #4]
    movs	r2, #250
    lsl	r2, r2, #1
    add	r0, r0, r2
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r3, =0xFFFFFE70
    add	r0, r0, r3
    b	.L_skip_587
    .ltorg
.L_skip_585:
    add	r0, r7, #0
    movs	r1, #3
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_588
    ldr	r0, [r7, #4]
    add	r0, #200
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    add	r0, #200
    str	r0, [r7, #8]
    ldrb	r2, [r7, #3]
    lsl	r1, r2, #28
    lsr	r0, r1, #28
    cmp	r0, #1
    bls	.L_skip_588
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r7, #3]
    b	.L_skip_588
.L_skip_586:
    movs	r0, #31
    ldrb	r4, [r7, #2]
    and	r0, r4
    cmp	r0, #16
    bne	.L_skip_588
    ldr	r0, [r7, #4]
    add	r0, #200
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    add	r0, #200
.L_skip_587:
    str	r0, [r7, #8]
.L_skip_588:
    movs	r2, #1
    ldr	r0, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_590
    ldr	r0, =PlayerDuelData
    ldr	r5, =UnkRam_0202787E - PlayerDuelData
    add	r0, r0, r5
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    ldr	r6, [sp, #56]
    cmp	r6, r0
    bne	.L_skip_590
    movs	r0, #28
    and	r0, r1
    cmp	r0, #12
    bne	.L_skip_590
    ldr	r0, =0x00001483
    sub	r1, r2, r6
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_589
    ldr	r0, [r7, #4]
    ldr	r1, =0xFFFFFED4
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_589:
    ldr	r1, =0x000015A2
    ldr	r0, [sp, #56]
    movs	r2, #255
    bl	F_08010C78
    movs	r1, #200
    mul	r1, r0
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_590:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_591
    ldr	r0, [sp, #44]
    bl	F_08010DE4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_591
    ldr	r0, =0x0000138E
    movs	r1, #131
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	ShowConfirmationPrompt
    add	r1, r0, #0
    cmp	r1, #0
    beq	.L_skip_591
    lsl	r0, r1, #5
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    lsl	r0, r0, #2
    ldr	r1, [r7, #4]
    add	r1, r1, r0
    str	r1, [r7, #4]
    ldr	r1, [r7, #8]
    add	r1, r1, r0
    str	r1, [r7, #8]
.L_skip_591:
    movs	r0, #2
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_592
    ldr	r1, =0x00001429
    ldr	r0, [sp, #56]
    movs	r2, #255
    bl	F_08010C78
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r2, r1, #4
    sub	r2, r2, r1
    lsl	r2, r2, #2
    ldr	r0, [r7, #8]
    add	r0, r0, r2
    str	r0, [r7, #8]
.L_skip_592:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    ldr	r5, [sp, #44]
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =CARD_8_CLAWS_SCORPION
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_593
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_593
    add	r0, r5, #0
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_593
    movs	r0, #150
    lsl	r0, r0, #4
    str	r0, [r7, #4]
.L_skip_593:
    ldr	r0, [r7, #4]
    cmp	r0, #0
    bge	.L_skip_594
    movs	r0, #0
    str	r0, [r7, #4]
.L_skip_594:
    ldr	r0, [r7, #8]
    cmp	r0, #0
    bge	.L_F_08015980
    movs	r0, #0
    str	r0, [r7, #8]
.L_F_08015980:
    add	sp, #64
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
