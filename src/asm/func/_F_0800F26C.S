.file "_F_0800F26C.S"
.thumb
F_0800F26C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r9, r1
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    movs	r2, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r5, r0, #31
    movs	r4, #127
    add	r6, r7, #0
    and	r6, r4
    ldr	r0, =Duelist
    mov	ip, r0
    lsl	r1, r6, #2
    add	r1, r1, r6
    lsl	r1, r1, #4
    ldr	r0, =DUELIST_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, ip
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r3, r0, #24
    and	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    add	r0, r3, #0
    mov	r8, r4
    mov	r3, r8
    and	r3, r0
    mov	r8, r3
    ldrh	r1, [r1, #50]
    lsl	r0, r1, #20
    lsr	r0, r0, #24
    and	r4, r0
    mov	sl, ip
    cmp	r3, #15
    bls	.L_skip
    b	.L_case_2
.L_skip:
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
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    mov	r0, r8
    add	r1, r0, r4
    movs	r0, #11
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =TargetSelect - Duelist
    add	r0, sl
    add	r1, r1, r0
    movs	r0, #255
    strb	r0, [r1, #0]
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #10
    bl	ClearCardFlag
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #13
    bl	ClearCardFlag
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #8
    bl	ClearCardFlag
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #9
    bl	ClearCardFlag
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #12
    bl	ClearCardFlag
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #21
    bl	ClearCardFlag
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #30
    bl	ClearCardFlag
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #31
    bl	ClearCardFlag
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #32
    bl	ClearCardFlag
    cmp	r8, r9
    bne	.L_skip_2
    b	.L_case_2
.L_skip_2:
    add	r0, r7, #0
    bl	ResetCardStats
    add	r0, r7, #0
    bl	IsOncePerTurnEffectMonster
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #14
    bl	SetCardFlag
.L_skip_3:
    ldr	r3, =card_number_to_id
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, sl
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_EXODIA_NECROSS
    cmp	r2, r0
    beq	.L_skip_4
    cmp	r2, r0
    bgt	.L_skip_5
    ldr	r0, =CARD_SLATE_WARRIOR
    cmp	r2, r0
    beq	.L_skip_6
    cmp	r2, r0
    bgt	.L_skip_7
    ldr	r0, =CARD_SATELLITE_CANNON
    cmp	r2, r0
    beq	.L_skip_4
    cmp	r2, r0
    bgt	.L_skip_8
    ldr	r0, =0x00001102
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_COPYCAT
    cmp	r2, r0
    beq	.L_skip_10
    b	.L_case_2
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_LEGENDARY_FIEND
    cmp	r2, r0
    beq	.L_skip_4
    cmp	r2, r0
    bgt	.L_skip_11
    movs	r0, #160
    lsl	r0, r0, #5
    b	.L_skip_9
    .ltorg
.L_skip_11:
    movs	r0, #173
    lsl	r0, r0, #5
    cmp	r2, r0
    beq	.L_skip_4
    add	r0, #78
    b	.L_skip_9
.L_skip_5:
    ldr	r0, =CARD_MAJI_GIRE_PANDA
    cmp	r2, r0
    beq	.L_skip_4
    cmp	r2, r0
    bgt	.L_skip_12
    ldr	r0, =CARD_EMES_THE_INFINITY
    cmp	r2, r0
    beq	.L_skip_4
    cmp	r2, r0
    bgt	.L_skip_13
    sub	r0, #45
    b	.L_skip_9
    .ltorg
.L_skip_13:
    ldr	r0, =CARD_RAGING_FLAME_SPRITE
    cmp	r2, r0
    beq	.L_skip_4
    add	r0, #10
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_MEGAROCK_DRAGON
    cmp	r2, r0
    beq	.L_skip_14
    cmp	r2, r0
    bgt	.L_skip_15
    sub	r0, #6
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_UFOROID_FIGHTER
    cmp	r2, r0
    beq	.L_skip_10
    add	r0, #24
.L_skip_9:
    cmp	r2, r0
    beq	.L_skip_4
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #14
    bl	ClearCardFlag
    b	.L_case_2
.L_skip_4:
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #58
    movs	r0, #0
    strb	r0, [r1, #0]
    b	.L_case_2
    .ltorg
.L_skip_14:
    mov	r3, r9
    cmp	r3, #0
    bne	.L_skip_16
    b	.L_case_2
.L_skip_16:
    movs	r0, #0
    strh	r0, [r1, #56]
    b	.L_case_2
.L_skip_10:
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_17
    b	.L_case_2
.L_skip_17:
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    b	.L_skip_18
    .ltorg
.L_case_7:
    add	r0, r7, #0
    bl	F_080118D0
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    add	r0, r7, #0
    bl	RemoveFromGraveyard
    ldr	r3, =card_number_to_id
    ldr	r2, =Duelist
    lsl	r0, r6, #2
    add	r0, r0, r6
    lsl	r0, r0, #4
    ldr	r1, =DUELIST_SIZE
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_5489
    cmp	r1, r0
    beq	.L_skip_20
    cmp	r1, r0
    bgt	.L_skip_21
    ldr	r0, =0x000012BB
    b	.L_skip_22
    .ltorg
.L_skip_21:
    ldr	r0, =CARD_ORD_6101
    cmp	r1, r0
    beq	.L_skip_20
    ldr	r0, =0x000018FB
.L_skip_22:
    cmp	r1, r0
    beq	.L_skip_23
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #14
    bl	ClearCardFlag
    b	.L_skip_24
.L_skip_23:
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #56]
.L_skip_24:
    add	r0, r7, #0
    movs	r1, #2
    bl	ClearCardFlagAt
    add	r0, r7, #0
    movs	r1, #3
    bl	ClearCardFlagAt
    add	r0, r7, #0
    movs	r1, #5
    bl	ClearCardFlagAt
    add	r0, r7, #0
    movs	r1, #15
    bl	ClearCardFlagAt
    add	r0, r7, #0
    movs	r1, #16
    bl	ClearCardFlagAt
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    add	r0, r7, #0
    bl	F_08010570
    add	r0, r7, #0
    movs	r1, #2
    bl	ClearCardFlagAt
    add	r0, r7, #0
    movs	r1, #3
    bl	ClearCardFlagAt
    add	r0, r7, #0
    movs	r1, #5
    bl	ClearCardFlagAt
    add	r0, r7, #0
    movs	r1, #15
    bl	ClearCardFlagAt
    add	r0, r7, #0
    movs	r1, #16
    bl	ClearCardFlagAt
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r3, [r1, #36]
    lsl	r0, r3, #17
.L_skip_19:
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_COPYCAT
    cmp	r2, r0
    beq	.L_skip_18
    ldr	r0, =CARD_UFOROID_FIGHTER
    cmp	r2, r0
    bne	.L_case_2
.L_skip_18:
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #56]
    b	.L_case_2
    .ltorg
.L_case_4:
    ldr	r3, =card_number_to_id
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    mov	r0, sl
    add	r5, r1, r0
    ldrh	r1, [r5, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_COPYCAT
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_25
    ldr	r0, =0x0000FFFF
    strh	r0, [r5, #56]
.L_skip_25:
    add	r0, r7, #0
    bl	RemoveLocationFromDeck
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    add	r0, r7, #0
    bl	RemoveLocationFromFusionDeck
.L_case_2:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
