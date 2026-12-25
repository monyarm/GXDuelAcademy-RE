.file "_F_08067E60.S"
.thumb
F_08067E60:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #280
    add	r7, r0, #0
    ldr	r1, =BattleState
    ldrb	r0, [r1, #11]
    add	r6, r1, #0
    cmp	r0, #12
    bls	.L_skip
    bl	.L_F_08068C8C
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_e2c, .L_case_e2c, .L_case_e2c, .L_case_e2c, .L_case_e2c, .L_case_e2c, .L_case_c94, .L_case_d38, .L_case_d70
.L_case:
    movs	r0, #2
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    bl	.L_F_0806931E
.L_skip_2:
    lsl	r2, r7, #1
    add	r0, r2, r7
    lsl	r0, r0, #3
    add	r1, r6, #0
    add	r1, #32
    add	r5, r0, r1
    ldr	r0, [r5, #0]
    mov	sl, r2
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r2, #0
    str	r2, [sp, #272]
    ldr	r3, =card_number_to_id
    ldr	r4, =Duelist
    mov	r9, r4
    ldr	r0, [r6, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_AMAZONESS_SWORDS_WOMAN
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_6
    ldr	r0, =CARD_RELINQUISHED
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_AMAZONESS_FIGHTER
    cmp	r1, r0
    beq	.L_skip_9
    ldr	r0, =CARD_MONK_FIGHTER
    cmp	r1, r0
    beq	.L_skip_9
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    lsr	r0, r4, #24
    bl	GetLinkedSpellTrap
    cmp	r0, #255
    beq	.L_skip_10
    ldr	r1, [r5, #0]
    ldrh	r3, [r6, #2]
    lsl	r2, r3, #19
    lsr	r2, r2, #24
    ldr	r3, [r6, #0]
    lsl	r3, r3, #11
    lsr	r3, r3, #24
    add	r0, r7, #0
    bl	F_0801AE7C
    movs	r0, #1
    sub	r4, r0, r7
    ldr	r1, [r5, #0]
    ldrh	r0, [r6, #2]
    lsl	r2, r0, #19
    lsr	r2, r2, #24
    ldr	r3, [r6, #0]
    lsl	r3, r3, #11
    lsr	r3, r3, #24
    add	r0, r4, #0
    bl	F_0801AE7C
    mov	r0, r8
    mul	r0, r7
    add	r0, r9
    ldr	r0, [r0, #0]
    ldr	r1, [r5, #0]
    cmp	r0, r1
    bhi	.L_skip_11
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	.L_F_0806931E
.L_skip_11:
    mov	r0, r8
    mul	r0, r4
    add	r0, r9
    ldr	r0, [r0, #0]
    cmp	r0, r1
    bhi	.L_skip_12
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	.L_F_0806931E
.L_skip_10:
    ldr	r1, [r5, #0]
    ldrh	r3, [r6, #2]
    lsl	r2, r3, #19
    lsr	r2, r2, #24
    ldr	r3, [r6, #0]
    lsl	r3, r3, #11
    lsr	r3, r3, #24
    add	r0, r7, #0
    bl	F_0801AE7C
    mov	r0, r8
    mul	r0, r7
    add	r0, r9
    ldr	r1, [r0, #0]
    ldr	r0, [r5, #0]
    cmp	r1, r0
    bhi	.L_skip_12
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	.L_F_0806931E
.L_skip_5:
    lsr	r1, r4, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
    movs	r4, #1
    sub	r4, r4, r7
    ldr	r1, [r5, #0]
    ldrh	r0, [r6, #2]
    lsl	r2, r0, #19
    lsr	r2, r2, #24
    ldr	r3, [r6, #0]
    lsl	r3, r3, #11
    lsr	r3, r3, #24
    add	r0, r4, #0
    bl	F_0801AE7C
    mov	r0, r8
    mul	r0, r4
    add	r0, r9
    ldr	r1, [r0, #0]
    ldr	r0, [r5, #0]
    cmp	r1, r0
    bhi	.L_skip_12
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	.L_F_0806931E
.L_skip_9:
    ldr	r0, =BattleState
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
    b	.L_skip_12
    .ltorg
.L_skip_8:
    mov	r1, sl
    add	r4, r1, r7
    lsl	r4, r4, #3
    add	r0, r6, #0
    add	r0, #32
    add	r4, r4, r0
    ldr	r1, [r4, #0]
    ldrh	r3, [r6, #2]
    lsl	r2, r3, #19
    lsr	r2, r2, #24
    ldr	r3, [r6, #0]
    lsl	r3, r3, #11
    lsr	r3, r3, #24
    add	r0, r7, #0
    bl	F_0801AE7C
    ldr	r1, =Duelist
    ldr	r0, =DUELIST_SIZE
    mul	r0, r7
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, [r4, #0]
    cmp	r1, r0
    bhi	.L_skip_12
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	.L_F_0806931E
    .ltorg
.L_skip_12:
    ldr	r1, =BattleState
    movs	r0, #1
    ldrb	r4, [r1, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_13
    b	.L_skip_4
.L_skip_13:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrh	r1, [r1, #2]
    lsl	r2, r1, #19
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_HINO_KAGU_TSUCHI
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    bgt	.L_skip_15
    ldr	r0, =CARD_AIRKNIGHT_PARSHATH
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    bgt	.L_skip_16
    ldr	r0, =CARD_ORD_4226
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    bgt	.L_skip_17
    sub	r0, #106
    b	.L_skip_18
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_THE_BISTRO_BUTCHER
    cmp	r1, r0
    beq	.L_skip_14
    add	r0, #246
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r0, =CARD_YATA_GARASU
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    bgt	.L_skip_19
    ldr	r0, =CARD_ORD_5042
    cmp	r1, r0
    beq	.L_skip_14
    add	r0, #206
    b	.L_skip_18
    .ltorg
.L_skip_19:
    ldr	r0, =0x00001502
    b	.L_skip_20
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_TOON_GEMINI_ELF
    cmp	r1, r0
    bgt	.L_skip_21
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_14
    sub	r0, #93
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    blt	.L_skip_22
    add	r0, #44
.L_skip_20:
    cmp	r1, r0
    bgt	.L_skip_22
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_22
    b	.L_skip_14
    .ltorg
.L_skip_21:
    ldr	r0, =CARD_ASWAN_APPARITION
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    bgt	.L_skip_23
    sub	r0, #255
    cmp	r1, r0
    beq	.L_skip_14
    add	r0, #50
.L_skip_18:
    cmp	r1, r0
    beq	.L_skip_14
    b	.L_skip_22
    .ltorg
.L_skip_23:
    ldr	r0, =CARD_NUBIAN_GUARD
    cmp	r1, r0
    beq	.L_skip_14
    add	r0, #176
    cmp	r1, r0
    bne	.L_skip_22
.L_skip_14:
    movs	r5, #1
    str	r5, [sp, #272]
.L_skip_22:
    ldr	r5, =BattleState
    movs	r4, #1
    sub	r3, r4, r7
    lsl	r0, r3, #1
    add	r0, r0, r3
    lsl	r2, r0, #3
    add	r0, r2, r5
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    bge	.L_skip_24
    mov	r0, sl
    add	r1, r0, r7
    lsl	r1, r1, #3
    add	r0, r5, #0
    add	r0, #28
    add	r1, r1, r0
    add	r0, r2, r0
    ldr	r1, [r1, #0]
    ldr	r0, [r0, #0]
    cmp	r1, r0
    bcs	.L_skip_24
    movs	r6, #0
    movs	r1, #255
    add	r0, sp, #12
    strb	r1, [r0, #0]
    ldr	r0, =0x0000162E
    add	r2, r4, #0
    lsl	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r1, #7
    str	r1, [sp, #0]
    str	r4, [sp, #4]
    add	r1, sp, #12
    str	r1, [sp, #8]
    movs	r1, #255
    movs	r3, #32
    bl	FindCardInZones
    cmp	r0, #0
    ble	.L_skip_25
    add	r0, sp, #12
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_25
    movs	r6, #1
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
.L_skip_25:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldr	r2, =BattleState
    mov	r8, r2
    ldrh	r0, [r2, #2]
    lsl	r5, r0, #19
    lsr	r1, r5, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =CARD_TWO_THOUSAND_NEEDLES
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_26
    movs	r6, #1
    lsr	r1, r5, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
.L_skip_26:
    cmp	r6, #0
    beq	.L_skip_24
    mov	r2, r8
    ldr	r1, [r2, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r7, #0
    movs	r2, #255
    bl	DestroyCard
.L_skip_24:
    ldr	r3, [sp, #272]
    cmp	r3, #0
    beq	.L_skip_27
    movs	r1, #1
    sub	r0, r1, r7
    and	r0, r1
    lsl	r0, r0, #31
    ldr	r4, =BattleState
    ldrh	r5, [r4, #2]
    lsl	r1, r5, #19
    lsr	r2, r1, #24
    ldr	r3, =0x28600000
    orr	r2, r3
    orr	r0, r2
    mov	r2, sl
    add	r3, r2, r7
    lsl	r3, r3, #3
    add	r2, r4, #0
    add	r2, #32
    add	r3, r3, r2
    lsr	r1, r1, #24
    ldr	r2, [r4, #0]
    lsr	r2, r2, #13
    lsl	r2, r2, #24
    lsl	r1, r1, #16
    orr	r1, r2
    ldrh	r3, [r3, #0]
    orr	r1, r3
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_4
    .ltorg
.L_skip_27:
    ldr	r1, =BattleState
    mov	r4, sl
    add	r3, r4, r7
    lsl	r3, r3, #3
    add	r0, r1, #0
    add	r0, #32
    add	r3, r3, r0
    ldrh	r5, [r1, #2]
    lsr	r2, r5, #5
    lsl	r2, r2, #24
    ldr	r0, [r1, #0]
    lsr	r0, r0, #13
    lsl	r0, r0, #24
    lsr	r2, r2, #8
    orr	r2, r0
    ldrh	r3, [r3, #0]
    orr	r2, r3
    add	r0, r7, #0
    movs	r1, #20
    bl	TriggerCardEffectEvent
.L_skip_4:
    ldr	r1, =BattleState
    ldrb	r0, [r1, #11]
    add	r0, #1
    bl	.L_F_0806928C
    .ltorg
.L_case_2:
    movs	r0, #1
    sub	r3, r0, r7
    lsl	r0, r3, #1
    add	r0, r0, r3
    lsl	r0, r0, #3
    add	r1, r6, #0
    add	r1, #32
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_28
    ldr	r7, =card_number_to_id
    mov	r9, r7
    ldr	r4, =Duelist
    ldr	r2, [r6, #0]
    lsl	r2, r2, #11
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
    ldr	r5, =DUELIST_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_GRAVEKEEPERS_VASSAL
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_28
    movs	r6, #0
    add	r0, r3, #0
    mul	r0, r5
    add	r2, r0, r4
    ldrb	r0, [r2, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_skip_28
    mov	r8, r4
    add	r4, r3, #0
    add	r7, r5, #0
    add	r5, r2, #0
.L_loop:
    add	r0, r4, #0
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =Duelist_hand
    add	r1, r8
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r7
    add	r0, r0, r1
    add	r0, r8
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    movs	r1, #254
    lsl	r1, r1, #4
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_29
    add	r0, r4, #0
    add	r1, r2, #0
    movs	r2, #0
    bl	CanPayLifePoints
    cmp	r0, #0
    beq	.L_skip_29
    .hword 0xF000, 0xFF80   @ bl	0x8069288
.L_skip_29:
    add	r6, #1
    ldrb	r0, [r5, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r5, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
.L_skip_28:
    ldr	r1, =BattleState
    ldrb	r0, [r1, #11]
    add	r0, #1
    bl	.L_F_0806928C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r4, #1
    sub	r5, r4, r7
    lsl	r0, r5, #1
    add	r0, r0, r5
    lsl	r0, r0, #3
    add	r1, r6, #0
    add	r1, #32
    add	r0, r0, r1
    mov	r8, r0
    ldr	r1, [r0, #0]
    cmp	r1, #0
    bne	.L_skip_30
    b	.L_skip_31
.L_skip_30:
    add	r0, r4, #0
    ldrb	r3, [r6, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_32
    b	.L_skip_33
.L_skip_32:
    ldr	r3, =card_number_to_id
    ldr	r4, =Duelist
    mov	sl, r4
    ldrh	r0, [r6, #2]
    lsl	r4, r0, #19
    lsr	r1, r4, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mov	r9, r2
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_AMAZONESS_SWORDS_WOMAN
    cmp	r1, r0
    beq	.L_skip_34
    cmp	r1, r0
    bgt	.L_skip_35
    ldr	r0, =CARD_RELINQUISHED
    cmp	r1, r0
    beq	.L_skip_36
    b	.L_skip_37
    .ltorg
.L_skip_35:
    ldr	r0, =CARD_AMAZONESS_FIGHTER
    cmp	r1, r0
    beq	.L_skip_38
    ldr	r0, =CARD_MONK_FIGHTER
    cmp	r1, r0
    beq	.L_skip_38
    b	.L_skip_37
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    lsr	r1, r4, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
    mov	r3, r8
    ldr	r1, [r3, #0]
    ldr	r2, [r6, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    ldrh	r4, [r6, #2]
    lsl	r3, r4, #19
    lsr	r3, r3, #24
    add	r0, r7, #0
    bl	F_0801AE7C
    mov	r0, r9
    mul	r0, r7
    add	r0, sl
    ldr	r1, [r0, #0]
    mov	r5, r8
    ldr	r0, [r5, #0]
    cmp	r1, r0
    bls	.L_skip_39
    b	.L_skip_40
.L_skip_39:
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	.L_F_0806931E
.L_skip_38:
    ldr	r0, =BattleState
    ldrh	r0, [r0, #2]
    lsl	r1, r0, #19
    lsr	r1, r1, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
    b	.L_skip_40
    .ltorg
.L_skip_36:
    lsr	r0, r4, #24
    bl	GetLinkedSpellTrap
    cmp	r0, #255
    beq	.L_skip_41
    mov	r0, r8
    ldr	r1, [r0, #0]
    ldr	r2, [r6, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    ldrh	r4, [r6, #2]
    lsl	r3, r4, #19
    lsr	r3, r3, #24
    add	r0, r5, #0
    bl	F_0801AE7C
    mov	r0, r8
    ldr	r1, [r0, #0]
    ldr	r2, [r6, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    ldrh	r4, [r6, #2]
    lsl	r3, r4, #19
    lsr	r3, r3, #24
    add	r0, r7, #0
    bl	F_0801AE7C
    mov	r0, r9
    mul	r0, r5
    add	r0, sl
    ldr	r0, [r0, #0]
    mov	r5, r8
    ldr	r1, [r5, #0]
    cmp	r0, r1
    bhi	.L_skip_42
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	.L_F_0806931E
.L_skip_42:
    mov	r0, r9
    mul	r0, r7
    add	r0, sl
    ldr	r0, [r0, #0]
    cmp	r0, r1
    bls	.L_skip_43
    b	.L_skip_40
.L_skip_43:
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	.L_F_0806931E
.L_skip_41:
    mov	r0, r8
    ldr	r1, [r0, #0]
    ldr	r2, [r6, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    ldrh	r4, [r6, #2]
    lsl	r3, r4, #19
    lsr	r3, r3, #24
    add	r0, r5, #0
    bl	F_0801AE7C
    mov	r0, r9
    mul	r0, r5
    add	r0, sl
    ldr	r1, [r0, #0]
    mov	r5, r8
    ldr	r0, [r5, #0]
    cmp	r1, r0
    bls	.L_skip_44
    b	.L_skip_40
.L_skip_44:
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	.L_F_0806931E
.L_skip_37:
    movs	r5, #1
    sub	r5, r5, r7
    lsl	r4, r5, #1
    add	r4, r4, r5
    lsl	r4, r4, #3
    add	r0, r6, #0
    add	r0, #32
    add	r4, r4, r0
    ldr	r1, [r4, #0]
    ldr	r2, [r6, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    ldrh	r0, [r6, #2]
    lsl	r3, r0, #19
    lsr	r3, r3, #24
    add	r0, r5, #0
    bl	F_0801AE7C
    ldr	r1, =Duelist
    ldr	r0, =DUELIST_SIZE
    mul	r0, r5
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, [r4, #0]
    cmp	r1, r0
    bls	.L_skip_45
    b	.L_skip_40
.L_skip_45:
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	.L_F_0806931E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_33:
    ldr	r2, [r6, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    movs	r3, #1
    neg	r3, r3
    add	r0, r5, #0
    bl	F_0801AE7C
    ldr	r1, =Duelist
    mov	r9, r1
    ldr	r0, =DUELIST_SIZE
    mul	r0, r5
    add	r0, r9
    ldr	r1, [r0, #0]
    mov	r2, r8
    ldr	r0, [r2, #0]
    cmp	r1, r0
    bhi	.L_skip_46
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	.L_F_0806931E
    .ltorg
.L_loop_2:
    add	r0, r7, #0
    add	r1, r3, #0
    bl	QueueShowSummonFromHand
    b	.L_skip_47
.L_skip_46:
    ldr	r5, =0x000017B5
    movs	r0, #135
    lsl	r0, r0, #1
    str	r0, [sp, #0]
    str	r4, [sp, #4]
    add	r0, r5, #0
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	CountCardInZones
    cmp	r0, #0
    beq	.L_skip_48
    movs	r6, #0
    ldr	r3, =card_number_to_id
    mov	sl, r3
    mov	r8, r9
    add	r4, r5, #0
.L_loop_3:
    add	r0, r7, #0
    movs	r1, #5
    add	r2, r6, #0
    bl	GetCardLocationAtSlot
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_49
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r0, [r0, #0]
    cmp	r0, r4
    beq	.L_loop_2
.L_skip_49:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop_3
.L_skip_47:
    movs	r0, #1
    sub	r0, r0, r7
    ldr	r1, =BattleState
    ldr	r1, [r1, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #255
    bl	DestroyCard
.L_skip_48:
    ldr	r3, =card_number_to_id
    ldr	r6, =Duelist
    ldr	r5, =BattleState
    ldr	r0, [r5, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DECAYED_COMMANDER
    cmp	r1, r0
    beq	.L_skip_50
    ldr	r0, =CARD_RAGING_FLAME_SPRITE
    cmp	r1, r0
    beq	.L_skip_51
    b	.L_skip_40
    .ltorg
.L_skip_50:
    movs	r0, #1
    sub	r5, r0, r7
    add	r1, r5, #0
    mul	r1, r2
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip_40
    lsr	r1, r4, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
    add	r0, r5, #0
    movs	r1, #1
    movs	r2, #1
    bl	RequestRandomDiscard
    b	.L_skip_40
.L_skip_51:
    lsr	r1, r4, #24
    add	r0, r7, #0
    bl	QueueHighlightCard
    movs	r0, #64
    cmp	r7, #0
    beq	.L_skip_52
    ldr	r0, =0x00008040
.L_skip_52:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    movs	r0, #1
    cmp	r7, #0
    beq	.L_skip_53
    ldr	r0, =0x00008001
.L_skip_53:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
.L_skip_40:
    ldr	r1, =card_number_to_id
    mov	sl, r1
    ldr	r5, =Duelist
    ldr	r3, =BattleState
    ldr	r2, [r3, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    movs	r4, #127
    mov	r9, r4
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    mov	r8, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GREAT_LONG_NOSE
    cmp	r1, r0
    bgt	.L_skip_54
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_55
    b	.L_skip_56
.L_skip_55:
    ldr	r0, =CARD_ORD_4775
    cmp	r1, r0
    bne	.L_skip_57
    b	.L_skip_56
.L_skip_57:
    cmp	r1, r0
    bgt	.L_skip_58
    ldr	r0, =CARD_WHITE_MAGICAL_HAT
    cmp	r1, r0
    bne	.L_skip_59
    b	.L_skip_56
.L_skip_59:
    cmp	r1, r0
    bgt	.L_skip_60
    sub	r0, #77
    cmp	r1, r0
    beq	.L_skip_61
    b	.L_skip_62
    .ltorg
.L_skip_60:
    ldr	r0, =CARD_ORD_4226
    cmp	r1, r0
    bne	.L_skip_63
    b	.L_skip_56
.L_skip_63:
    ldr	r0, =0x000011B1
.L_loop_4:
    cmp	r1, r0
    bne	.L_skip_64
    b	.L_skip_56
.L_skip_64:
    b	.L_skip_62
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_58:
    ldr	r0, =CARD_ORD_5042
    cmp	r1, r0
    bne	.L_skip_65
    b	.L_skip_56
.L_skip_65:
    cmp	r1, r0
    bgt	.L_skip_66
    sub	r0, #19
    b	.L_loop_4
    .ltorg
.L_skip_66:
    movs	r0, #164
    lsl	r0, r0, #5
    cmp	r1, r0
    bne	.L_skip_67
    b	.L_skip_56
.L_skip_67:
    add	r0, #127
    b	.L_loop_4
.L_skip_54:
    ldr	r0, =CARD_TOON_GEMINI_ELF
    cmp	r1, r0
    bgt	.L_skip_68
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_69
    b	.L_skip_56
.L_skip_69:
    sub	r0, #93
    cmp	r1, r0
    bne	.L_skip_70
    b	.L_skip_56
.L_skip_70:
    cmp	r1, r0
    bgt	.L_skip_71
    sub	r0, #2
    b	.L_loop_4
    .ltorg
.L_skip_71:
    ldr	r0, =CARD_DON_ZALOOG
    cmp	r1, r0
    ble	.L_skip_72
    b	.L_skip_62
.L_skip_72:
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_73
    b	.L_skip_62
.L_skip_73:
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_68:
    ldr	r0, =CARD_ASWAN_APPARITION
    cmp	r1, r0
    bne	.L_skip_74
    b	.L_skip_56
.L_skip_74:
    cmp	r1, r0
    bgt	.L_skip_75
    sub	r0, #255
    cmp	r1, r0
    beq	.L_skip_56
    add	r0, #50
    b	.L_loop_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_75:
    ldr	r0, =CARD_NUBIAN_GUARD
    cmp	r1, r0
    beq	.L_skip_56
    add	r0, #176
    cmp	r1, r0
    bne	.L_skip_62
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_61:
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r1, [r3, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_62
    ldrh	r0, [r3, #2]
    lsl	r2, r0, #19
    lsr	r1, r2, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r5
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_62
    movs	r6, #5
    mov	r9, r5
    sub	r1, r4, r7
    mov	r8, r1
    add	r0, r7, #0
    and	r0, r4
    lsl	r0, r0, #31
    mov	sl, r0
    add	r5, r3, #0
.L_loop_5:
    movs	r0, #11
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =TargetSelect - Duelist
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_76
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_76
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldr	r1, =CARD_SPIRAL_SPEAR_STRIKE
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_76
    add	r0, r4, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_76
    movs	r0, #163
    lsl	r0, r0, #22
    orr	r4, r0
    mov	r3, sl
    orr	r4, r3
    mov	r0, r8
    lsl	r2, r0, #1
    add	r2, r8
    lsl	r2, r2, #3
    add	r0, r5, #0
    add	r0, #32
    add	r2, r2, r0
    ldr	r1, [r5, #0]
    lsr	r1, r1, #13
    lsl	r1, r1, #24
    ldrh	r3, [r5, #2]
    lsr	r0, r3, #5
    lsl	r0, r0, #24
    lsr	r1, r1, #8
    orr	r1, r0
    ldrh	r2, [r2, #0]
    orr	r1, r2
    add	r0, r4, #0
    bl	TriggerCardEffectEventAtLocation
.L_skip_76:
    add	r6, #1
    cmp	r6, #9
    ble	.L_loop_5
.L_skip_62:
    movs	r0, #0
    cmp	r0, #0
    beq	.L_skip_77
.L_skip_56:
    movs	r4, #1
    lsl	r0, r7, #31
    ldr	r5, =BattleState
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r2, r1, #24
    ldr	r3, =0x28600000
    orr	r2, r3
    orr	r0, r2
    sub	r4, r4, r7
    lsl	r3, r4, #1
    add	r3, r3, r4
    lsl	r3, r3, #3
    add	r2, r5, #0
    add	r2, #32
    add	r3, r3, r2
    lsr	r1, r1, #24
    ldrh	r5, [r5, #2]
    lsr	r2, r5, #5
    lsl	r2, r2, #24
    lsl	r1, r1, #16
    orr	r1, r2
    ldrh	r3, [r3, #0]
    orr	r1, r3
    bl	TryTriggerCardEffect
    b	.L_skip_31
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_77:
    movs	r0, #1
    sub	r0, r0, r7
    ldr	r4, =BattleState
    lsl	r3, r0, #1
    add	r3, r3, r0
    lsl	r3, r3, #3
    add	r1, r4, #0
    add	r1, #32
    add	r3, r3, r1
    ldr	r2, [r4, #0]
    lsr	r2, r2, #13
    lsl	r2, r2, #24
    ldrh	r4, [r4, #2]
    lsr	r1, r4, #5
    lsl	r1, r1, #24
    lsr	r2, r2, #8
    orr	r2, r1
    ldrh	r3, [r3, #0]
    orr	r2, r3
    movs	r1, #20
    bl	TriggerCardEffectEvent
.L_skip_31:
    ldr	r1, =BattleState
    ldrb	r0, [r1, #11]
    add	r0, #1
    bl	.L_F_0806928C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    bl	CleanupCardActions
    ldr	r6, =BattleState
    movs	r0, #1
    sub	r5, r0, r7
    lsl	r0, r5, #1
    add	r0, r0, r5
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_78
    ldrh	r4, [r6, #2]
    lsl	r0, r4, #19
    lsr	r0, r0, #24
    movs	r2, #1
    add	r1, r7, #0
    and	r1, r2
    lsl	r1, r1, #15
    movs	r3, #132
    lsl	r3, r3, #4
    add	r2, r3, #0
    orr	r1, r2
    ldr	r2, [r6, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    ldr	r4, =Duelist
    ldr	r3, =DUELIST_SIZE
    add	r0, r5, #0
    mul	r0, r3
    add	r0, r0, r4
    ldrh	r1, [r0, #18]
    add	r1, #1
    strh	r1, [r0, #18]
    ldr	r5, =card_number_to_id
    ldr	r0, [r6, #0]
    lsl	r6, r0, #11
    lsr	r1, r6, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldr	r1, =CARD_VAMPIRE_ORCHIS
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_78
    add	r0, r2, #0
    add	r1, #1
    movs	r2, #1
    movs	r3, #4
    bl	CountLinkedCardsNamed
    cmp	r0, #0
    beq	.L_skip_78
    add	r0, r7, #0
    bl	CanPlayerSpecialSummon
    cmp	r0, #0
    beq	.L_skip_78
    add	r0, r7, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_78
    add	r0, r7, #0
    add	r1, r7, #0
    movs	r2, #9
    bl	SummonTokenAskPosition
.L_skip_78:
    ldr	r6, =BattleState
    lsl	r0, r7, #1
    add	r0, r0, r7
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_79
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r2, #1
    sub	r1, r2, r7
    and	r1, r2
    lsl	r1, r1, #15
    movs	r4, #132
    lsl	r4, r4, #4
    add	r2, r4, #0
    orr	r1, r2
    ldrh	r5, [r6, #2]
    lsl	r2, r5, #19
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    ldr	r4, =Duelist
    ldr	r3, =DUELIST_SIZE
    add	r0, r7, #0
    mul	r0, r3
    add	r0, r0, r4
    ldrh	r1, [r0, #18]
    add	r1, #1
    strh	r1, [r0, #18]
    ldr	r5, =card_number_to_id
    ldrh	r0, [r6, #2]
    lsl	r2, r0, #19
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
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldr	r1, =CARD_VAMPIRE_ORCHIS
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_79
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    add	r1, #1
    movs	r2, #1
    movs	r3, #4
    bl	CountLinkedCardsNamed
    cmp	r0, #0
    beq	.L_skip_79
    add	r0, r7, #0
    bl	CanPlayerSpecialSummon
    cmp	r0, #0
    beq	.L_skip_79
    add	r0, r7, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_79
    add	r0, r7, #0
    add	r1, r7, #0
    movs	r2, #9
    bl	SummonTokenAskPosition
.L_skip_79:
    bl	ProcessCardActions
    ldr	r1, =BattleState
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	.L_F_0806928C
    .ltorg
.L_case_c94:
    cmp	r7, #0
    beq	.L_skip_80
    add	r4, sp, #16
    ldr	r5, =str_you_have_received_battle_damage_will_you
    movs	r0, #254
    lsl	r0, r0, #4
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ReplaceStringInTemplate2
    add	r0, r4, #0
    bl	AskYesOrNoQuestion
    b	.L_skip_81
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_80:
    ldr	r1, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_82
    ldr	r0, =PromptState
    ldr	r3, =PromptState_answer
    add	r0, r0, r3
    movs	r1, #1
    strh	r1, [r0, #0]
.L_skip_81:
    ldr	r1, =BattleState
    ldrb	r0, [r1, #11]
    add	r0, #1
    strb	r0, [r1, #11]
    b	.L_skip_83
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_82:
    ldr	r4, =0x0000F057
    movs	r0, #254
    lsl	r0, r0, #4
    bl	CardIdToNumber
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    bl	QueueDuelCommandOneArg
    ldr	r1, =DuelEngine
    movs	r4, #179
    lsl	r4, r4, #3
    add	r1, r1, r4
    movs	r0, #3
    neg	r0, r0
    ldrb	r5, [r1, #0]
    and	r0, r5
    strb	r0, [r1, #0]
.L_skip_83:
    ldr	r1, =BattleState
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	.L_F_0806928C
    .ltorg
.L_case_d38:
    ldr	r1, =DuelEngine
    movs	r7, #179
    lsl	r7, r7, #3
    add	r0, r1, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    blt	.L_skip_84
    .hword 0xE371   @ b.n	0x806928e
.L_skip_84:
    ldr	r0, =PromptState
    ldr	r2, =0x000005A2
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    ldr	r3, =PromptState_answer
    add	r0, r0, r3
    strh	r1, [r0, #0]
    ldrb	r0, [r6, #11]
    add	r0, #1
    strb	r0, [r6, #11]
    .hword 0xE366   @ b.n	0x806928e
    .ltorg
.L_case_d70:
    ldr	r0, =PromptState
    ldr	r4, =PromptState_answer
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_85
    movs	r6, #0
    ldr	r5, =Duelist
    mov	r8, r5
    movs	r0, #1
    sub	r3, r0, r7
    ldr	r4, =DUELIST_SIZE
    add	r0, r3, #0
    mul	r0, r4
    add	r2, r0, r5
    ldrb	r0, [r2, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_skip_85
    mov	r9, r8
    add	r5, r3, #0
    mov	r8, r4
    ldr	r0, =card_number_to_id
    mov	sl, r0
    add	r3, r2, #0
.L_loop_6:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r1, =Duelist_hand
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mov	r2, r8
    mul	r2, r1
    add	r1, r2, #0
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    movs	r1, #254
    lsl	r1, r1, #4
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_86
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #0
    str	r3, [sp, #276]
    bl	CanPayLifePoints
    ldr	r3, [sp, #276]
    cmp	r0, #0
    beq	.L_skip_86
    .hword 0xE320   @ b.n	0x8069298
.L_skip_86:
    add	r6, #1
    ldrb	r4, [r3, #27]
    lsr	r1, r4, #7
    movs	r0, #63
    ldrb	r2, [r3, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop_6
.L_skip_85:
    ldr	r1, =BattleState
    movs	r0, #2
    b	.L_F_0806928C
    .ltorg
.L_F_08068C8C:
.L_case_e2c:
    bl	CleanupCardActions
    ldr	r3, =card_number_to_id
    ldr	r4, =Duelist
    mov	sl, r4
    ldr	r5, =BattleState
    ldr	r0, [r5, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r0, #127
    mov	r9, r0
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
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MYSTICAL_BEAST_SERKET
    cmp	r1, r0
    bne	.L_8c8c_skip
    b	.L_8c8c_skip_2
.L_8c8c_skip:
    cmp	r1, r0
    bgt	.L_8c8c_skip_3
    sub	r0, #211
    cmp	r1, r0
    beq	.L_8c8c_skip_4
    cmp	r1, r0
    bgt	.L_8c8c_skip_5
    ldr	r0, =CARD_DIMENSIONAL_WARRIOR
    cmp	r1, r0
    beq	.L_8c8c_skip_6
    b	.L_8c8c_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_8c8c_skip_5:
    ldr	r0, =CARD_SLATE_WARRIOR
    cmp	r1, r0
    beq	.L_8c8c_skip_8
    add	r0, #7
    cmp	r1, r0
    beq	.L_8c8c_skip_8
    b	.L_8c8c_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_8c8c_skip_3:
    ldr	r0, =CARD_D_D_WARRIOR_LADY
    cmp	r1, r0
    beq	.L_8c8c_skip_6
    cmp	r1, r0
    bgt	.L_8c8c_skip_9
    ldr	r0, =CARD_ZOMBYRA_THE_DARK
    cmp	r1, r0
    bne	.L_8c8c_skip_10
    b	.L_8c8c_skip_11
.L_8c8c_skip_10:
    add	r0, #176
    cmp	r1, r0
    beq	.L_8c8c_skip_4
    b	.L_8c8c_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_8c8c_skip_9:
    ldr	r0, =CARD_HARPIE_LADY_3
    cmp	r1, r0
    beq	.L_8c8c_skip_6
    add	r0, #58
    cmp	r1, r0
    bne	.L_8c8c_skip_12
    b	.L_8c8c_skip_13
.L_8c8c_skip_12:
    b	.L_8c8c_skip_7
    .ltorg
.L_8c8c_skip_6:
    ldr	r4, =BattleState
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_8c8c_skip_14
    b	.L_8c8c_skip_15
.L_8c8c_skip_14:
    add	r0, r7, #0
    and	r0, r1
    lsl	r0, r0, #31
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r2, r1, #24
    ldr	r3, =0x26600000
    orr	r2, r3
    orr	r0, r2
    lsr	r1, r1, #24
    ldrh	r4, [r4, #2]
    lsl	r2, r4, #19
    lsr	r2, r2, #24
    lsl	r2, r2, #16
    orr	r1, r2
    bl	TriggerCardEffectEventAtLocation
    b	.L_8c8c_skip_7
    .ltorg
.L_8c8c_skip_4:
    lsr	r0, r4, #24
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_8c8c_skip_16
    b	.L_8c8c_skip_7
.L_8c8c_skip_16:
    movs	r0, #60
    cmp	r7, #0
    beq	.L_8c8c_skip_17
    ldr	r0, =0x0000803C
.L_8c8c_skip_17:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #14
    bl	QueueActionParams
    b	.L_8c8c_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_8c8c_skip_8:
    ldr	r3, =BattleState
    lsl	r0, r7, #1
    add	r0, r0, r7
    lsl	r0, r0, #3
    add	r0, r0, r3
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    bne	.L_8c8c_skip_18
    b	.L_8c8c_skip_7
.L_8c8c_skip_18:
    lsl	r0, r7, #31
    ldr	r6, [r3, #0]
    lsl	r6, r6, #11
    lsr	r1, r6, #24
    movs	r2, #228
    lsl	r2, r2, #21
    orr	r1, r2
    orr	r0, r1
    ldrh	r3, [r3, #2]
    lsl	r4, r3, #19
    lsr	r3, r4, #24
    mov	r9, r3
    ldr	r5, =Duelist
    mov	sl, r5
    add	r2, r3, #0
    movs	r5, #127
    add	r1, r5, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    add	r4, r3, #0
    movs	r3, #128
    add	r1, r3, #0
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r4, =DUELIST_SIZE
    mov	r8, r4
    mov	r4, r8
    mul	r4, r1
    add	r1, r4, #0
    add	r2, r2, r1
    add	r2, sl
    ldr	r1, [r2, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    mov	r2, r9
    orr	r1, r2
    lsr	r4, r6, #24
    add	r2, r4, #0
    and	r5, r2
    lsl	r2, r5, #2
    add	r2, r2, r5
    lsl	r2, r2, #4
    add	r6, r4, #0
    and	r3, r6
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    mov	r5, r8
    mul	r5, r3
    add	r3, r5, #0
    add	r2, r2, r3
    add	r2, sl
    ldr	r2, [r2, #48]
    lsr	r2, r2, #12
    lsl	r2, r2, #24
    lsl	r4, r4, #16
    orr	r4, r2
    orr	r1, r4
    bl	TriggerCardEffectEventAtLocation
    b	.L_8c8c_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_8c8c_skip_2:
    lsl	r0, r7, #1
    add	r0, r0, r7
    lsl	r0, r0, #3
    add	r0, r0, r5
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    bne	.L_8c8c_skip_7
    movs	r0, #1
    sub	r0, r0, r7
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r5
    add	r1, #36
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    cmp	r0, #0
    beq	.L_8c8c_skip_7
    lsr	r1, r4, #24
    add	r0, r7, #0
    bl	QueueHighlightCard
    ldr	r2, [r5, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    add	r2, r1, #0
    add	r0, r7, #0
    movs	r3, #11
    b	.L_8c8c_skip_19
.L_8c8c_skip_11:
    lsl	r0, r7, #1
    add	r0, r0, r7
    lsl	r0, r0, #3
    add	r0, r0, r5
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    bne	.L_8c8c_skip_7
    movs	r0, #1
    sub	r0, r0, r7
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r5
    add	r1, #36
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    cmp	r0, #0
    beq	.L_8c8c_skip_7
    lsr	r1, r4, #24
    add	r0, r7, #0
    bl	QueueHighlightCard
    ldr	r2, [r5, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    add	r2, r1, #0
    add	r0, r7, #0
    movs	r3, #12
.L_8c8c_skip_19:
    bl	QueueLinkCardOrZone
    movs	r0, #1
    cmp	r7, #0
    beq	.L_8c8c_skip_20
    ldr	r0, =0x00008001
.L_8c8c_skip_20:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    b	.L_8c8c_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_8c8c_skip_13:
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_8c8c_skip_21
    b	.L_8c8c_skip_15
.L_8c8c_skip_21:
    ldrh	r3, [r5, #2]
    lsl	r2, r3, #19
    lsr	r1, r2, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, sl
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_8c8c_skip_7
    lsr	r1, r4, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
    ldrh	r5, [r5, #2]
    lsl	r1, r5, #19
    lsr	r1, r1, #24
    add	r0, r7, #0
    movs	r2, #0
    movs	r3, #0
    bl	ChangeBattlePosition
.L_8c8c_skip_7:
    ldr	r4, =BattleState
    mov	r8, r4
    movs	r0, #1
    ldrb	r5, [r4, #0]
    and	r0, r5
    mov	r6, r8
    cmp	r0, #0
    beq	.L_8c8c_skip_22
    b	.L_8c8c_skip_15
.L_8c8c_skip_22:
    ldr	r3, =card_number_to_id
    ldrh	r0, [r6, #2]
    lsl	r5, r0, #19
    lsr	r1, r5, #24
    movs	r4, #127
    add	r0, r4, #0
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
    ldr	r2, =DUELIST_SIZE
    mov	sl, r2
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_5044
    ldr	r2, =Duelist
    mov	ip, r2
    cmp	r1, r0
    bne	.L_8c8c_skip_23
    b	.L_8c8c_skip_24
.L_8c8c_skip_23:
    cmp	r1, r0
    bgt	.L_8c8c_skip_25
    sub	r0, #164
    cmp	r1, r0
    bne	.L_8c8c_skip_26
    b	.L_8c8c_skip_27
.L_8c8c_skip_26:
    cmp	r1, r0
    bgt	.L_8c8c_skip_28
    ldr	r0, =CARD_DIMENSIONAL_WARRIOR
    cmp	r1, r0
    beq	.L_8c8c_skip_29
    ldr	r0, =CARD_REFLECT_BOUNDER
    cmp	r1, r0
    beq	.L_8c8c_skip_30
    b	.L_8c8c_skip_15
    .ltorg
.L_8c8c_skip_28:
    ldr	r0, =CARD_INJECTION_FAIRY_LILY
    cmp	r1, r0
    beq	.L_8c8c_skip_31
    add	r0, #6
    cmp	r1, r0
    bne	.L_8c8c_skip_32
    b	.L_8c8c_skip_24
.L_8c8c_skip_32:
    b	.L_8c8c_skip_15
    .ltorg
.L_8c8c_skip_25:
    ldr	r0, =CARD_KELBEK
    cmp	r1, r0
    bne	.L_8c8c_skip_33
    b	.L_8c8c_skip_27
.L_8c8c_skip_33:
    cmp	r1, r0
    bgt	.L_8c8c_skip_34
    sub	r0, #119
    cmp	r1, r0
    bne	.L_8c8c_skip_35
    b	.L_8c8c_skip_36
.L_8c8c_skip_35:
    add	r0, #3
    cmp	r1, r0
    bne	.L_8c8c_skip_37
    b	.L_8c8c_skip_38
.L_8c8c_skip_37:
    b	.L_8c8c_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_8c8c_skip_34:
    ldr	r0, =CARD_HARPIE_LADY_3
    cmp	r1, r0
    beq	.L_8c8c_skip_29
    cmp	r1, r0
    bgt	.L_8c8c_skip_39
    ldr	r0, =CARD_D_D_WARRIOR_LADY
    cmp	r1, r0
    beq	.L_8c8c_skip_29
    b	.L_8c8c_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_8c8c_skip_39:
    ldr	r0, =CARD_KANGAROO_CHAMP
    cmp	r1, r0
    bne	.L_8c8c_skip_40
    b	.L_8c8c_skip_41
.L_8c8c_skip_40:
    b	.L_8c8c_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_8c8c_skip_31:
    lsr	r0, r5, #24
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_8c8c_skip_42
    b	.L_8c8c_skip_15
.L_8c8c_skip_42:
    movs	r0, #60
    cmp	r7, #1
    beq	.L_8c8c_skip_43
    ldr	r0, =0x0000803C
.L_8c8c_skip_43:
    mov	r3, r8
    ldrh	r3, [r3, #2]
    lsl	r1, r3, #19
    lsr	r1, r1, #24
    movs	r2, #14
    bl	QueueActionParams
    b	.L_8c8c_skip_15
    .ltorg
.L_8c8c_skip_29:
    movs	r1, #1
    sub	r0, r1, r7
    and	r0, r1
    lsl	r0, r0, #31
    ldrh	r4, [r6, #2]
    lsl	r3, r4, #19
    lsr	r1, r3, #24
    ldr	r2, =0x26600000
    orr	r1, r2
    orr	r0, r1
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    lsr	r3, r3, #24
    lsl	r3, r3, #16
    b	.L_8c8c_skip_44
    .ltorg
.L_8c8c_skip_30:
    lsr	r1, r5, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r3, =Duelist
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_8c8c_skip_45
    b	.L_8c8c_skip_15
.L_8c8c_skip_45:
    movs	r1, #1
    sub	r0, r1, r7
    lsr	r1, r5, #24
    bl	QueueHighlightCard
    mov	r2, r8
    ldrh	r2, [r2, #2]
    lsl	r3, r2, #19
    lsr	r1, r3, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r5, sl
    mul	r5, r0
    add	r0, r5, #0
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r4, #0
    and	r1, r0
    cmp	r1, #0
    beq	.L_8c8c_skip_46
    cmp	r1, #17
    beq	.L_8c8c_skip_46
    b	.L_8c8c_skip_15
.L_8c8c_skip_46:
    lsr	r0, r3, #24
    movs	r2, #1
    sub	r1, r2, r7
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    add	r2, r0, #0
    bl	SendCardToGraveyard
    b	.L_8c8c_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_8c8c_skip_27:
    movs	r1, #1
    sub	r0, r1, r7
    and	r0, r1
    lsl	r0, r0, #31
    ldrh	r1, [r6, #2]
    lsl	r3, r1, #19
    lsr	r1, r3, #24
    ldr	r2, =0x26600000
    orr	r1, r2
    orr	r0, r1
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    lsr	r3, r3, #24
    lsl	r3, r3, #16
    b	.L_8c8c_skip_44
    .ltorg
.L_8c8c_skip_24:
    movs	r2, #1
    sub	r1, r2, r7
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    bne	.L_8c8c_skip_47
    b	.L_8c8c_skip_15
.L_8c8c_skip_47:
    and	r1, r2
    lsl	r0, r1, #31
    ldrh	r2, [r6, #2]
    lsl	r2, r2, #19
    mov	r8, r2
    lsr	r1, r2, #24
    movs	r2, #228
    lsl	r2, r2, #21
    orr	r1, r2
    orr	r0, r1
    ldr	r5, [r6, #0]
    lsl	r5, r5, #11
    lsr	r3, r5, #24
    mov	r9, r3
    mov	r4, r8
    lsr	r2, r4, #24
    movs	r4, #127
    add	r1, r4, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    mov	r7, r8
    lsr	r6, r7, #24
    movs	r3, #128
    add	r1, r3, #0
    and	r1, r6
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r6, =DUELIST_SIZE
    mul	r1, r6
    add	r2, r2, r1
    add	r2, ip
    ldr	r1, [r2, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    mov	r2, r9
    orr	r1, r2
    lsr	r7, r7, #24
    and	r4, r2
    lsl	r2, r4, #2
    add	r2, r2, r4
    lsl	r2, r2, #4
    lsr	r5, r5, #24
    and	r3, r5
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    mul	r3, r6
    add	r2, r2, r3
    add	r2, ip
    ldr	r2, [r2, #48]
    lsr	r2, r2, #12
    lsl	r2, r2, #24
    add	r3, r7, #0
    lsl	r3, r3, #16
    orr	r3, r2
.L_8c8c_skip_44:
    orr	r1, r3
    bl	TriggerCardEffectEventAtLocation
    b	.L_8c8c_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_8c8c_skip_36:
    movs	r0, #1
    sub	r4, r0, r7
    lsl	r0, r4, #1
    add	r0, r0, r4
    lsl	r0, r0, #3
    add	r0, r8
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    beq	.L_8c8c_skip_48
    b	.L_8c8c_skip_15
.L_8c8c_skip_48:
    lsl	r0, r7, #1
    add	r0, r0, r7
    lsl	r0, r0, #3
    add	r0, r8
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    bne	.L_8c8c_skip_49
    b	.L_8c8c_skip_15
.L_8c8c_skip_49:
    lsr	r1, r5, #24
    add	r0, r4, #0
    bl	QueueHighlightCard
    mov	r1, r8
    ldrh	r1, [r1, #2]
    lsl	r2, r1, #19
    lsr	r1, r2, #24
    add	r2, r1, #0
    add	r0, r4, #0
    movs	r3, #11
    bl	QueueLinkCardOrZone
    movs	r0, #1
    cmp	r7, #1
    beq	.L_8c8c_skip_50
    ldr	r0, =0x00008001
.L_8c8c_skip_50:
    mov	r2, r8
    ldrh	r2, [r2, #2]
    lsl	r1, r2, #19
    b	.L_8c8c_skip_51
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_8c8c_skip_38:
    movs	r3, #1
    sub	r4, r3, r7
    lsl	r0, r4, #1
    add	r0, r0, r4
    lsl	r0, r0, #3
    add	r0, r8
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    bne	.L_8c8c_skip_15
    lsl	r0, r7, #1
    add	r0, r0, r7
    lsl	r0, r0, #3
    add	r0, r8
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    beq	.L_8c8c_skip_15
    lsr	r1, r5, #24
    add	r0, r4, #0
    bl	QueueHighlightCard
    mov	r5, r8
    ldrh	r5, [r5, #2]
    lsl	r2, r5, #19
    lsr	r1, r2, #24
    add	r2, r1, #0
    add	r0, r4, #0
    movs	r3, #12
    bl	QueueLinkCardOrZone
    movs	r0, #1
    cmp	r7, #1
    beq	.L_8c8c_skip_52
    ldr	r0, =0x00008001
.L_8c8c_skip_52:
    mov	r7, r8
    ldrh	r7, [r7, #2]
    lsl	r1, r7, #19
.L_8c8c_skip_51:
    lsr	r1, r1, #24
    bl	QueueActionParam
    b	.L_8c8c_skip_15
    .ltorg
    ldr	r1, =BattleState
    movs	r0, #10
.L_F_0806928C:
    strb	r0, [r1, #11]
.L_8c8c_loop:
    movs	r0, #0
    b	.L_8c8c_skip_53
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    add	r0, r5, #0
    add	r1, r4, #0
    bl	QueueShowSummonFromHand
    add	r0, r7, #0
    add	r1, r4, #0
    movs	r2, #0
    bl	MoveCardToGraveyard
    ldr	r2, =BattleState
    lsl	r0, r5, #1
    add	r0, r0, r5
    lsl	r0, r0, #3
    add	r1, r2, #0
    add	r1, #32
    add	r0, r0, r1
    movs	r1, #0
    str	r1, [r0, #0]
    movs	r0, #2
    strb	r0, [r2, #11]
    add	r0, r5, #0
    bl	PayForChainEnergy
    b	.L_8c8c_loop
    .ltorg
.L_8c8c_skip_41:
    mov	r0, r8
    ldr	r2, [r0, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r3, =Duelist
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_8c8c_skip_15
    lsr	r1, r5, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
    movs	r4, #1
    sub	r0, r4, r7
    mov	r5, r8
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #0
    movs	r3, #0
    bl	ChangeBattlePosition
.L_8c8c_skip_15:
    bl	ProcessCardActions
.L_F_0806931E:
    movs	r0, #1
.L_8c8c_skip_53:
    add	sp, #280
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
