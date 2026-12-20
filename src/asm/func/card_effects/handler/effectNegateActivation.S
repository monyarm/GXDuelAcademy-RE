.file "effectNegateActivation.S"
.thumb
EffectNegateActivation:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    add	r5, r1, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r5, #0
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r4, =card_number_to_id
    ldr	r7, =Duelist
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r1, r2, #24
    movs	r0, #127
    mov	r8, r0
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
    mov	sl, r2
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_PALADIN
    mov	r9, r7
    mov	r4, sp
    strh	r3, [r4, #0]
    cmp	r1, r0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r1, r0
    bgt	.L_skip_6
    ldr	r0, =CARD_MARYOKUTAI
    cmp	r1, r0
    bne	.L_skip_7
    b	.L_skip_5
.L_skip_7:
    cmp	r1, r0
    bgt	.L_skip_8
    ldr	r0, =CARD_MAGIC_JAMMER
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_5
.L_skip_9:
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #8
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r0, =0x000012FF
    b	.L_skip_12
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_ORD_5263
    cmp	r1, r0
    beq	.L_skip_13
    cmp	r1, r0
    bgt	.L_skip_14
    sub	r0, #1
.L_skip_11:
    cmp	r1, r0
    beq	.L_skip_15
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r0, =0x00001541
    b	.L_skip_16
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_ARMOR_BREAK
    cmp	r1, r0
    beq	.L_skip_13
    cmp	r1, r0
    bgt	.L_skip_17
    ldr	r0, =CARD_ANTI_SPELL
    cmp	r1, r0
    bne	.L_skip_18
    b	.L_skip_5
.L_skip_18:
    cmp	r1, r0
    bgt	.L_skip_19
    sub	r0, #10
    cmp	r1, r0
    bne	.L_skip_20
    b	.L_skip_21
.L_skip_20:
    b	.L_skip_2
    .ltorg
.L_skip_19:
    ldr	r0, =0x00001721
.L_skip_16:
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_2
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_DIVINE_WRATH
    cmp	r1, r0
    bne	.L_skip_22
    b	.L_skip_23
.L_skip_22:
    cmp	r1, r0
    bgt	.L_skip_24
    sub	r0, #15
.L_skip_12:
    cmp	r1, r0
    bne	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    ldr	r0, =CARD_ROYAL_SURRENDER
    cmp	r1, r0
    ble	.L_skip_27
    b	.L_skip_2
.L_skip_27:
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_28
    b	.L_skip_2
.L_skip_28:
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    add	r0, r6, #0
    add	r1, r5, #0
    bl	ConditionOnActivation
    cmp	r0, #0
    bne	.L_skip_29
    b	.L_skip_2
.L_skip_29:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    movs	r1, #80
    cmp	r0, #0
    beq	.L_skip_30
    ldr	r1, =0x00008050
.L_skip_30:
    add	r0, r1, #0
    movs	r1, #0
    bl	QueueActionParam
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    add	r0, r6, #0
    add	r1, r5, #0
    bl	ConditionOnActivation
    cmp	r0, #0
    bne	.L_skip_31
    b	.L_skip_2
.L_skip_31:
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r1, #80
    cmp	r0, #0
    beq	.L_skip_32
    ldr	r1, =0x00008050
.L_skip_32:
    add	r0, r1, #0
    movs	r1, #1
    bl	QueueActionParam
    ldr	r4, =Duelist
    ldrh	r5, [r5, #0]
    lsl	r5, r5, #23
    lsr	r1, r5, #24
    movs	r3, #127
    add	r0, r3, #0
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
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #10
    bls	.L_skip_33
    b	.L_skip_2
.L_skip_33:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    lsr	r1, r5, #24
    b	.L_skip_34
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    cmp	r5, #0
    bne	.L_skip_35
    b	.L_skip_2
.L_skip_35:
    ldr	r3, =card_stats
    ldrh	r0, [r5, #0]
    lsl	r4, r0, #23
    lsr	r1, r4, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    mov	ip, r0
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
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_36
    b	.L_skip_2
.L_skip_36:
    ldr	r0, =EffectContext
    ldr	r3, =EffectContext_handler_step
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip_37
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r1, #80
    cmp	r0, #0
    beq	.L_skip_38
    ldr	r1, =0x00008050
.L_skip_38:
    add	r0, r1, #0
    movs	r1, #1
    bl	QueueActionParam
    add	r0, r4, #0
    ldrb	r6, [r6, #0]
    and	r0, r6
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_39
    ldr	r2, =0x0000803B
.L_skip_39:
    ldrh	r5, [r5, #0]
    lsl	r1, r5, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #31
    bl	QueueActionParams
    movs	r0, #127
    b	.L_skip_40
    .ltorg
.L_skip_37:
    lsr	r1, r4, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #10
    bls	.L_skip_41
    b	.L_skip_2
.L_skip_41:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    lsr	r1, r4, #24
    mov	r3, sp
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    b	.L_skip_42
.L_skip_26:
    cmp	r5, #0
    bne	.L_skip_43
    b	.L_skip_2
.L_skip_43:
    ldr	r3, =card_stats
    ldrh	r4, [r5, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    movs	r4, #127
    add	r0, r4, #0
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
    ldr	r7, =DUELIST_SIZE
    mul	r0, r7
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
    cmp	r0, #21
    bne	.L_skip_2
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r1, #80
    cmp	r0, #0
    beq	.L_skip_44
    ldr	r1, =0x00008050
.L_skip_44:
    add	r0, r1, #0
    movs	r1, #1
    bl	QueueActionParam
    ldrh	r5, [r5, #0]
    lsl	r3, r5, #23
    lsr	r1, r3, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #10
    bhi	.L_skip_2
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    b	.L_skip_45
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    add	r0, r6, #0
    add	r1, r5, #0
    bl	ConditionJarRobber
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #1
    ldrb	r3, [r6, #0]
    and	r0, r3
    movs	r1, #80
    cmp	r0, #0
    beq	.L_skip_46
    ldr	r1, =0x00008050
.L_skip_46:
    add	r0, r1, #0
    movs	r1, #0
    bl	QueueActionParam
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    movs	r1, #1
    bl	DrawCards
    b	.L_skip_2
    .ltorg
.L_skip_23:
    movs	r0, #1
    ldrb	r4, [r6, #0]
    and	r0, r4
    movs	r1, #80
    cmp	r0, #0
    beq	.L_skip_47
    ldr	r1, =0x00008050
.L_skip_47:
    add	r0, r1, #0
    movs	r1, #1
    bl	QueueActionParam
    ldrh	r5, [r5, #0]
    lsl	r3, r5, #23
    lsr	r1, r3, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #10
    bhi	.L_skip_2
    ldrb	r4, [r6, #0]
    lsl	r0, r4, #31
.L_skip_45:
    lsr	r0, r0, #31
    lsr	r1, r3, #24
.L_skip_34:
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
.L_skip_42:
    lsr	r2, r2, #24
    bl	DestroyCard
.L_skip_2:
    movs	r0, #0
.L_skip_40:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
