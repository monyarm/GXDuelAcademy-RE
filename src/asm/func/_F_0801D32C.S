.file "_F_0801D32C.S"
.thumb
F_0801D32C:
    push	{r4, r5, lr}
    add	r5, r0, #0
    movs	r2, #127
    and	r2, r5
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip
    add	r0, r5, #0
    movs	r1, #14
    bl	ClearCardFlagAt
    b	.L_return
.L_skip:
    ldr	r3, =Duelist
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r4, r1, r3
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	IsUnionMonster
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r5, #0
    movs	r1, #19
    bl	SetCardFlagAt
.L_skip_2:
    ldr	r1, =card_number_to_id
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_4468
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #89
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #2
    cmp	r1, r0
    blt	.L_skip_5
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_SLATE_WARRIOR
    cmp	r1, r0
    beq	.L_skip_6
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #114
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_ORD_5489
    cmp	r1, r0
    bne	.L_skip_5
.L_skip_6:
    ldr	r4, =Duelist
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    b	.L_skip_8
    .ltorg
.L_skip_3:
    ldr	r4, =Duelist
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #5
    beq	.L_skip_9
    cmp	r3, #5
    bgt	.L_skip_10
.L_skip_8:
    cmp	r3, #0
    beq	.L_skip_9
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    cmp	r3, #10
    beq	.L_skip_9
    cmp	r3, #13
    beq	.L_skip_9
.L_skip_11:
    add	r0, r5, #0
    movs	r1, #14
    bl	ClearCardFlagAt
    b	.L_skip_9
.L_skip_5:
    add	r0, r5, #0
    movs	r1, #14
    bl	ClearCardFlagAt
.L_skip_9:
    add	r0, r5, #0
    bl	CanFlipFaceDownAtLocation
    cmp	r0, #0
    beq	.L_skip_12
    add	r0, r5, #0
    movs	r1, #19
    bl	SetCardFlagAt
.L_skip_12:
    add	r0, r5, #0
    bl	IsOncePerTurnEffectMonster
    cmp	r0, #0
    beq	.L_skip_13
    add	r0, r5, #0
    movs	r1, #14
    bl	SetCardFlagAt
.L_skip_13:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #167
    cmp	r1, r0
    beq	.L_skip_16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_ELEMENT_DRAGON
    cmp	r1, r0
    beq	.L_skip_17
    b	.L_return
    .ltorg
.L_skip_14:
    add	r0, r5, #0
    movs	r1, #19
    bl	SetCardFlagAt
    add	r0, r5, #0
    movs	r1, #14
    bl	SetCardFlagAt
    b	.L_return
.L_skip_17:
    add	r0, r5, #0
    movs	r1, #19
    bl	SetCardFlagAt
    b	.L_return
.L_skip_16:
    add	r0, r5, #0
    movs	r1, #14
    bl	SetCardFlagAt
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
