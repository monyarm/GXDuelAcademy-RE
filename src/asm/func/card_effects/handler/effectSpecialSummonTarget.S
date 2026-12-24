.file "effectSpecialSummonTarget.S"
.thumb
EffectSpecialSummonTarget:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    add	r4, r0, #0
    ldrb	r5, [r4, #9]
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r6, [r0, #0]
    cmp	r6, #126
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r6, #128
    beq	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    add	r0, r4, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    movs	r2, #15
    ldrb	r0, [r4, #8]
    and	r0, r2
    mov	ip, r0
    cmp	r0, #1
    beq	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    ldr	r1, =card_number_to_id
    mov	sl, r1
    ldr	r3, =Duelist
    ldrh	r2, [r4, #0]
    lsl	r7, r2, #23
    lsr	r1, r7, #24
    movs	r0, #127
    mov	r8, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r7, #24
    add	r0, r6, #0
    and	r0, r2
    lsr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mov	r9, r2
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DIMENSION_DISTORTION
    mov	sl, r3
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    cmp	r1, r0
    bgt	.L_skip_11
    ldr	r0, =CARD_HIDDEN_SOLDIER
    cmp	r1, r0
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    cmp	r1, r0
    bgt	.L_skip_14
    ldr	r0, =CARD_CHIMERA_THE_FLYING_MYTHICAL_BEAST
    cmp	r1, r0
    bne	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    add	r0, #86
    cmp	r1, r0
    beq	.L_skip_17
    b	.L_skip_18
    .ltorg
.L_skip_14:
    ldr	r0, =CARD_DARK_FLARE_KNIGHT
    cmp	r1, r0
    bne	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    cmp	r1, r0
    bge	.L_skip_21
    b	.L_skip_18
.L_skip_21:
    add	r0, #60
    cmp	r1, r0
    ble	.L_skip_22
    b	.L_skip_18
.L_skip_22:
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_23
    b	.L_skip_18
.L_skip_23:
    b	.L_skip_20
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_PETEN_THE_DARK_CLOWN
    cmp	r1, r0
    beq	.L_skip_20
    cmp	r1, r0
    bgt	.L_skip_24
    sub	r0, #176
    cmp	r1, r0
    bne	.L_skip_25
    b	.L_skip_13
.L_skip_25:
    cmp	r1, r0
    bgt	.L_skip_26
    sub	r0, #2
    b	.L_skip_27
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    ldr	r0, =CARD_SPIRIT_CALLER
    cmp	r1, r0
    beq	.L_skip_16
    b	.L_skip_18
    .ltorg
.L_skip_24:
    ldr	r0, =CARD_HERO_SIGNAL
    cmp	r1, r0
    beq	.L_skip_20
    cmp	r1, r0
    bgt	.L_skip_28
    sub	r0, #86
.L_skip_27:
    cmp	r1, r0
    beq	.L_skip_20
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    ldr	r0, =CARD_D_D_M_DIFFERENT_DIMENSION_MASTER
    cmp	r1, r0
    beq	.L_skip_29
    b	.L_skip_18
    .ltorg
.L_skip_17:
    add	r1, r5, #0
    mov	r0, r8
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    and	r6, r5
    lsr	r1, r6, #7
    mov	r2, r9
    mul	r2, r1
    add	r1, r2, #0
    add	r0, r0, r1
    add	r0, sl
    ldr	r1, [r0, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #13
    beq	.L_skip_30
    b	.L_skip_2
.L_skip_30:
    ldr	r0, =0x000012FB
    movs	r3, #132
    lsl	r3, r3, #3
    movs	r1, #131
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    mov	r1, ip
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    bl	CountCardInZones
    cmp	r0, #0
    beq	.L_skip_31
    b	.L_skip_2
.L_skip_31:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #24
    b	.L_skip_32
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, sl
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #13
    beq	.L_skip_33
    b	.L_skip_2
.L_skip_33:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #16
    b	.L_skip_32
    .ltorg
.L_skip_20:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #0
    bl	RecordSpecialSummonAskPosition
    ldr	r6, =Duelist
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r5, r0
    lsl	r0, r5, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #12
    beq	.L_skip_34
    b	.L_skip_18
    .ltorg
.L_skip_29:
    lsr	r0, r7, #24
    bl	QueueUseOncePerTurnEffect
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #0
    bl	RecordSpecialSummonAskPosition
    add	r1, r5, #0
    mov	r2, r8
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    and	r5, r6
    lsr	r1, r5, #7
    mov	r2, r9
    mul	r2, r1
    add	r1, r2, #0
    add	r0, r0, r1
    add	r0, sl
    ldr	r1, [r0, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #12
    bne	.L_skip_18
.L_skip_34:
    movs	r0, #126
    b	.L_skip_35
.L_skip_10:
    add	r1, r5, #0
    mov	r0, r8
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    and	r6, r5
    lsr	r1, r6, #7
    mov	r2, r9
    mul	r2, r1
    add	r1, r2, #0
    add	r0, r0, r1
    add	r0, sl
    ldr	r1, [r0, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #14
    bne	.L_skip_2
    b	.L_skip_36
.L_skip_13:
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, sl
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #15
    bne	.L_skip_2
.L_skip_36:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #0
.L_skip_32:
    bl	RecordSpecialSummonAskPosition
.L_skip_18:
    movs	r0, #10
    b	.L_skip_35
    .ltorg
.L_skip_4:
    movs	r0, #1
    ldrb	r4, [r4, #0]
    and	r0, r4
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_37
    ldr	r1, =0x00008024
.L_skip_37:
    add	r0, r1, #0
    bl	QueueAction
.L_skip_2:
    movs	r0, #0
.L_skip_35:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
