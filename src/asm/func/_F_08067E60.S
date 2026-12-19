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
    ldr	r1, =UnkRam_02020C20
    ldrb	r0, [r1, #11]
    add	r6, r1, #0
    cmp	r0, #12
    bls	.L_skip
    bl	F_08068C8C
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
    ldrh	r4, [r1, #36]
    lsr	r6, r0, #32
    ldrh	r4, [r1, #36]
    lsr	r6, r0, #32
    ldrh	r4, [r1, #36]
    lsr	r6, r0, #32
    ldrh	r4, [r1, #36]
    lsr	r6, r0, #32
    ldrh	r4, [r1, #36]
    lsr	r6, r0, #32
    ldrh	r4, [r1, #36]
    lsr	r6, r0, #32
    ldrh	r4, [r6, #22]
    lsr	r6, r0, #32
    ldrh	r0, [r3, #28]
    lsr	r6, r0, #32
    ldrh	r0, [r2, #30]
    lsr	r6, r0, #32
.L_case:
    movs	r0, #2
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    bl	F_0806931E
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
    ldr	r4, =PlayerDuelData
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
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
    bl	F_08015B80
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
    bl	F_0806931E
.L_skip_11:
    mov	r0, r8
    mul	r0, r4
    add	r0, r9
    ldr	r0, [r0, #0]
    cmp	r0, r1
    bhi	.L_skip_12
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	F_0806931E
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
    bl	F_0806931E
.L_skip_5:
    lsr	r1, r4, #24
    add	r0, r7, #0
    bl	F_0801AA84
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
    bl	F_0806931E
.L_skip_9:
    ldr	r0, =UnkRam_02020C20
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r7, #0
    bl	F_0801AA84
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
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, [r4, #0]
    cmp	r1, r0
    bhi	.L_skip_12
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	F_0806931E
    .ltorg
.L_skip_12:
    ldr	r1, =UnkRam_02020C20
    movs	r0, #1
    ldrb	r4, [r1, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_13
    b	.L_skip_4
.L_skip_13:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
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
    ldr	r0, =0x000013B2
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
    ldr	r5, =UnkRam_02020C20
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
    bl	F_08010A30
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
    bl	F_0801AA84
.L_skip_25:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldr	r2, =UnkRam_02020C20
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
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
    bl	F_0801AA84
.L_skip_26:
    cmp	r6, #0
    beq	.L_skip_24
    mov	r2, r8
    ldr	r1, [r2, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r7, #0
    movs	r2, #255
    bl	F_080184C0
.L_skip_24:
    ldr	r3, [sp, #272]
    cmp	r3, #0
    beq	.L_skip_27
    movs	r1, #1
    sub	r0, r1, r7
    and	r0, r1
    lsl	r0, r0, #31
    ldr	r4, =UnkRam_02020C20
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
    bl	F_080234F4
    b	.L_skip_4
    .ltorg
.L_skip_27:
    ldr	r1, =UnkRam_02020C20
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
    bl	F_08059478
.L_skip_4:
    ldr	r1, =UnkRam_02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    bl	F_0806928C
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
    ldr	r4, =PlayerDuelData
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
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_GRAVEKEEPER_S_VASSAL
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
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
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
    bl	F_08030280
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
    ldr	r1, =UnkRam_02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    bl	F_0806928C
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
    ldr	r4, =PlayerDuelData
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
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
    bl	F_0801AA84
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
    bl	F_0806931E
.L_skip_38:
    ldr	r0, =UnkRam_02020C20
    ldrh	r0, [r0, #2]
    lsl	r1, r0, #19
    lsr	r1, r1, #24
    add	r0, r7, #0
    bl	F_0801AA84
    b	.L_skip_40
    .ltorg
.L_skip_36:
    lsr	r0, r4, #24
    bl	F_08015B80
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
    bl	F_0806931E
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
    bl	F_0806931E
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
    bl	F_0806931E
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
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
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
    bl	F_0806931E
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
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r0, r9
    ldr	r1, [r0, #0]
    mov	r2, r8
    ldr	r0, [r2, #0]
    cmp	r1, r0
    bhi	.L_skip_46
    movs	r0, #5
    strb	r0, [r6, #10]
    bl	F_0806931E
    .ltorg
.L_loop_2:
    add	r0, r7, #0
    add	r1, r3, #0
    bl	F_0801AA84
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
    bl	ShowConfirmationPrompt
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
    bl	F_0800E6A0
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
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
    ldr	r1, =UnkRam_02020C20
    ldr	r1, [r1, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #255
    bl	F_080184C0
.L_skip_48:
    ldr	r3, =card_number_to_id
    ldr	r6, =PlayerDuelData
    ldr	r5, =UnkRam_02020C20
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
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
    bl	F_0801AA84
    add	r0, r5, #0
    movs	r1, #1
    movs	r2, #1
    bl	F_08026ADC
    b	.L_skip_40
.L_skip_51:
    lsr	r1, r4, #24
    add	r0, r7, #0
    bl	F_0801AAA4
    movs	r0, #64
    cmp	r7, #0
    beq	.L_skip_52
    ldr	r0, =0x00008040
.L_skip_52:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	F_08022084
    movs	r0, #1
    cmp	r7, #0
    beq	.L_skip_53
    ldr	r0, =0x00008001
.L_skip_53:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	F_08022084
.L_skip_40:
    ldr	r1, =card_number_to_id
    mov	sl, r1
    ldr	r5, =PlayerDuelData
    ldr	r3, =UnkRam_02020C20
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
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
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
    ldr	r0, =0x000013B2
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
    ldr	r1, =TargetSelect - PlayerDuelData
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
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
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
    bl	F_0800E158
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
    bl	F_080234F4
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
    ldr	r5, =UnkRam_02020C20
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
    bl	F_080314B4
    b	.L_skip_31
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_77:
    movs	r0, #1
    sub	r0, r0, r7
    ldr	r4, =UnkRam_02020C20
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
    bl	F_08059478
.L_skip_31:
    ldr	r1, =UnkRam_02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    bl	F_0806928C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    bl	CleanupCardActions
    ldr	r6, =UnkRam_02020C20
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
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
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
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_78
    add	r0, r7, #0
    bl	CheckPlayerCanActivateEffects
    cmp	r0, #0
    beq	.L_skip_78
    add	r0, r7, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_78
    add	r0, r7, #0
    add	r1, r7, #0
    movs	r2, #9
    bl	F_0806CB30
.L_skip_78:
    ldr	r6, =UnkRam_02020C20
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
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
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
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_79
    add	r0, r7, #0
    bl	CheckPlayerCanActivateEffects
    cmp	r0, #0
    beq	.L_skip_79
    add	r0, r7, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_79
    add	r0, r7, #0
    add	r1, r7, #0
    movs	r2, #9
    bl	F_0806CB30
.L_skip_79:
    bl	ProcessCardActions
    ldr	r1, =UnkRam_02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	F_0806928C
    .ltorg
    cmp	r7, #0
    beq	.L_skip_80
    add	r4, sp, #16
    ldr	r5, =str_you_have_received_battle_damage_will_you
    movs	r0, #254
    lsl	r0, r0, #4
    bl	F_080DD72C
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
    ldr	r3, =PromptState_unk_816_0
    add	r0, r0, r3
    movs	r1, #1
    strh	r1, [r0, #0]
.L_skip_81:
    ldr	r1, =UnkRam_02020C20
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
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    bl	F_08026E60
    ldr	r1, =UnkRam_02020630
    movs	r4, #179
    lsl	r4, r4, #3
    add	r1, r1, r4
    movs	r0, #3
    neg	r0, r0
    ldrb	r5, [r1, #0]
    and	r0, r5
    strb	r0, [r1, #0]
.L_skip_83:
    ldr	r1, =UnkRam_02020C20
    ldrb	r0, [r1, #11]
    add	r0, #1
    b	F_0806928C
    .ltorg
    ldr	r1, =UnkRam_02020630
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
    ldr	r3, =PromptState_unk_816_0
    add	r0, r0, r3
    strh	r1, [r0, #0]
    ldrb	r0, [r6, #11]
    add	r0, #1
    strb	r0, [r6, #11]
    .hword 0xE366   @ b.n	0x806928e
    .ltorg
    ldr	r0, =PromptState
    ldr	r4, =PromptState_unk_816_0
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_85
    movs	r6, #0
    ldr	r5, =PlayerDuelData
    mov	r8, r5
    movs	r0, #1
    sub	r3, r0, r7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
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
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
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
    bl	F_08030280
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
    ldr	r1, =UnkRam_02020C20
    movs	r0, #2
    b	F_0806928C
    .ltorg
