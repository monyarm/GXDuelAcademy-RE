.file "_F_08023D6C.S"
.thumb
F_08023D6C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #308
    ldr	r6, =EffectContext
    ldr	r0, =0x000007CC
    add	r4, r6, r0
    ldrb	r3, [r4, #0]
    lsl	r2, r3, #24
    lsr	r1, r2, #25
    add	r7, r6, #0
    cmp	r1, #5
    bne	.L_skip
    b	.L_skip_20
.L_skip:
    cmp	r1, #5
    bgt	.L_skip_6
    cmp	r1, #2
    bne	.L_skip_2
    b	.L_skip_15
.L_skip_2:
    cmp	r1, #2
    bgt	.L_skip_3
    cmp	r1, #1
    beq	.L_skip_11
    bl	.L_F_08024F4C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r1, #3
    bne	.L_skip_4
    b	.L_skip_16
.L_skip_4:
    cmp	r1, #4
    bne	.L_skip_5
    b	.L_skip_17
.L_skip_5:
    bl	.L_F_08024F4C
.L_skip_6:
    cmp	r1, #7
    bne	.L_skip_7
    bl	.L_F_08024628
.L_skip_7:
    cmp	r1, #7
    bge	.L_skip_8
    b	.L_skip_37
.L_skip_8:
    cmp	r1, #10
    bne	.L_skip_9
    bl	.L_F_080246B0
.L_skip_9:
    cmp	r1, #100
    bne	.L_skip_10
    bl	.L_F_08024F14
.L_skip_10:
    bl	.L_F_08024F4C
.L_skip_11:
    ldr	r5, =EffectContext_chain + CardChain_unk_241
    add	r0, r6, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #1
    bhi	.L_skip_12
    lsr	r0, r2, #25
    add	r0, #4
    lsl	r0, r0, #1
    and	r1, r3
    orr	r1, r0
    strb	r1, [r4, #0]
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r0, =0x0000F061
    ldr	r1, =EffectContext_chain + CardChain_unk_240_0
    add	r4, r6, r1
    ldrb	r2, [r4, #0]
    lsr	r1, r2, #1
    bl	QueueDuelCommandOneArg
    movs	r7, #0
    ldrb	r4, [r4, #0]
    lsr	r0, r4, #1
    cmp	r7, r0
    bge	.L_skip_13
    ldr	r3, =EffectContext_chain + CardChain_unk_240_0
    add	r5, r6, r3
    movs	r0, #193
    lsl	r0, r0, #2
    add	r4, r6, r0
.L_loop:
    mov	r0, sp
    strh	r7, [r0, #0]
    add	r0, #2
    add	r1, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0000F062
    mov	r1, sp
    movs	r2, #26
    bl	QueueDuelCommand
    add	r4, #24
    add	r7, #1
    ldrb	r1, [r5, #0]
    lsr	r0, r1, #1
    cmp	r7, r0
    blt	.L_loop
.L_skip_13:
    ldr	r0, =0x0000F064
    ldr	r1, =EffectContext
    ldr	r2, =EffectContext_chain + CardChain_unk_240_0
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsr	r1, r1, #1
    bl	QueueDuelCommandOneArg
    ldr	r1, =DuelEngine
    ldr	r3, =0x00000352
    add	r1, r1, r3
    movs	r0, #2
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
.L_skip_14:
    ldr	r2, =EffectContext
    ldr	r5, =0x000007CC
    add	r2, r2, r5
    ldrb	r3, [r2, #0]
    lsr	r1, r3, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r3
    b	.L_skip_45
    .ltorg
.L_skip_15:
    movs	r1, #193
    lsl	r1, r1, #2
    add	r0, r6, r1
    movs	r1, #1
    bl	ShowChain
    ldrb	r2, [r4, #0]
    lsr	r1, r2, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    bl	.L_F_08024F40
.L_skip_16:
    bl	F_080084A4
    cmp	r0, #0
    bne	.L_F_08023F06
    ldrb	r2, [r4, #0]
    lsr	r1, r2, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_F_08023F06
.L_skip_17:
    ldr	r1, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r0, =DuelEngine
    ldr	r3, =0x00000352
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    bne	.L_skip_19
.L_skip_18:
    bl	F_0802F9C4
.L_F_08023F06:
    movs	r0, #1
    bl	.L_F_08025022
    .ltorg
.L_skip_19:
    ldr	r4, =0x000007CC
    add	r3, r7, r4
    ldrb	r2, [r3, #0]
    lsr	r1, r2, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    b	.L_F_08023F06
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    bl	HandleWinCondition
    cmp	r0, #0
    beq	.L_skip_21
    movs	r5, #241
    lsl	r5, r5, #3
    add	r2, r6, r5
    bl	.L_F_08024716
.L_skip_21:
    ldr	r2, =EffectContext_chain + CardChain_unk_240_0
    add	r2, r2, r6
    mov	r8, r2
    ldrb	r5, [r2, #0]
    lsl	r3, r5, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r5, #193
    lsl	r5, r5, #2
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r3, r3, #25
    sub	r3, #1
    lsl	r0, r3, #1
    add	r0, r0, r3
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =DUELIST_SIZE
    mov	r9, r1
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r2, r2, r0
    ldr	r0, =Duelist
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    bl	FindCardEffect
    movs	r2, #250
    lsl	r2, r2, #3
    add	r1, r6, r2
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_22
    movs	r0, #1
    ldrb	r3, [r4, #0]
    and	r0, r3
    movs	r1, #200
    bl	.L_F_08024F40
    .ltorg
.L_skip_22:
    ldr	r0, =EffectContext_handler
    add	r3, r6, r0
    ldr	r2, =card_effect_table
    movs	r0, #0
    ldrsh	r1, [r1, r0]
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r2, #4
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r3, #0]
    cmp	r0, #0
    bne	.L_skip_23
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #200
    bl	.L_F_08024F40
    .ltorg
.L_skip_23:
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r3, r2, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    ldr	r0, =Duelist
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
    cmp	r0, #20
    bhi	.L_skip_24
    b	.L_skip_29
.L_skip_24:
    movs	r2, #0
    mov	sl, r2
    lsr	r0, r3, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r4, =0x00000305
    add	r1, r1, r4
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #4
    beq	.L_skip_25
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    neg	r1, r0
    orr	r1, r0
    lsr	r1, r1, #31
    mov	sl, r1
.L_skip_25:
    mov	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    ldr	r0, =Duelist
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    ldr	r2, =card_number_to_id
    mov	r8, r2
    cmp	r0, #4
    bne	.L_skip_27
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    ldr	r0, =Duelist
    add	r2, r2, r0
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r7, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_27
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    ldr	r5, =Duelist
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =CARD_CATHEDRAL_OF_NOBLES
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_26
    lsr	r0, r3, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    add	r1, r1, r4
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #6
    beq	.L_skip_27
    movs	r0, #1
    mov	sl, r0
    b	.L_skip_27
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    movs	r1, #1
    mov	sl, r1
.L_skip_27:
    ldr	r4, =Duelist
    ldr	r6, =EffectContext
    ldr	r2, =EffectContext_chain + CardChain_unk_240_0
    add	r7, r6, r2
    ldrb	r3, [r7, #0]
    lsl	r5, r3, #24
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =CARD_ORD_5246
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_28
    movs	r4, #0
    mov	sl, r4
    lsr	r0, r5, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r5, =0x00000306
    add	r1, r1, r5
    movs	r0, #9
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_28:
    mov	r3, sl
    cmp	r3, #0
    beq	.L_skip_30
    ldrb	r7, [r7, #0]
    lsr	r0, r7, #1
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r4, =0x00000306
    add	r1, r1, r4
    movs	r0, #8
    ldrb	r5, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    b	.L_skip_30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    lsr	r0, r3, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r0, =0x00000306
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    cmp	r0, #0
    bge	.L_skip_30
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #200
    bl	.L_F_08024F40
    .ltorg
.L_skip_30:
    ldr	r2, =EffectContext
    ldr	r3, =EffectContext_chain + CardChain_unk_240_0
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #24
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r2
    movs	r4, #193
    lsl	r4, r4, #2
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r3, r0, #24
    movs	r1, #251
    lsl	r1, r1, #3
    add	r0, r2, r1
    movs	r1, #0
    strb	r3, [r0, #0]
    ldr	r4, =0x000007CE
    add	r0, r2, r4
    strb	r1, [r0, #0]
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r2
    ldr	r1, =0x00000306
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    add	r7, r2, #0
    cmp	r0, #0
    bge	.L_skip_34
    lsr	r0, r5, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r7
    ldr	r2, =0x00000306
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    cmp	r0, #0
    bge	.L_skip_34
    ldr	r4, =Duelist
    add	r2, r3, #0
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #5
    beq	.L_skip_32
    cmp	r3, #5
    bgt	.L_skip_31
    cmp	r3, #0
    beq	.L_skip_32
    b	.L_skip_33
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    cmp	r3, #10
    bne	.L_skip_33
.L_skip_32:
    ldr	r2, =EffectContext
    ldr	r3, =EffectContext_chain + CardChain_unk_240_0
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r2
    movs	r4, #193
    lsl	r4, r4, #2
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    movs	r5, #251
    lsl	r5, r5, #3
    add	r2, r2, r5
    ldrb	r1, [r2, #0]
    movs	r2, #255
    bl	DestroyCard
.L_skip_33:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007CC
    add	r0, r0, r1
    movs	r1, #1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #200
    orr	r1, r2
    strb	r1, [r0, #0]
    bl	.L_F_08025020
    .ltorg
.L_skip_34:
    ldr	r3, =0x000007C6
    add	r0, r7, r3
    movs	r1, #0
    movs	r3, #128
    strb	r3, [r0, #0]
    ldr	r4, =0x000007C7
    add	r0, r7, r4
    strb	r1, [r0, #0]
    ldr	r5, =0x000007CC
    add	r4, r7, r5
    ldrb	r2, [r4, #0]
    lsr	r1, r2, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r6, =Duelist
    ldr	r1, =0x00000544
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #24
    lsr	r1, r2, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r4, #193
    lsl	r4, r4, #2
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #25
    sub	r2, #1
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r0, r0, r7
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    ldr	r0, =DUELIST_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r5, r0
    cmp	r5, #5
    beq	.L_skip_36
    cmp	r5, #5
    bgt	.L_skip_35
    cmp	r5, #0
    beq	.L_skip_36
    b	.L_F_08023F06
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_35:
    cmp	r5, #10
    beq	.L_skip_36
    b	.L_F_08023F06
.L_skip_36:
    ldr	r2, =0x00000544
    add	r0, r7, r2
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #1
    bl	QueueActionParam
    b	.L_F_08023F06
    .ltorg
.L_skip_37:
    bl	HandleWinCondition
    mov	r9, r0
    cmp	r0, #0
    beq	.L_skip_38
    movs	r5, #241
    lsl	r5, r5, #3
    add	r2, r6, r5
    b	.L_F_08024716
.L_skip_38:
    ldr	r2, =EffectContext_chain + CardChain_unk_240_0
    add	r7, r6, r2
    ldrb	r3, [r7, #0]
    lsr	r1, r3, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    movs	r4, #187
    lsl	r4, r4, #2
    add	r4, r4, r6
    mov	r8, r4
    add	r0, r8
    bl	ResolvesOnOtherGba
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_41
    add	r3, sp, #256
    ldrb	r0, [r7, #0]
    lsl	r2, r0, #24
    lsr	r1, r2, #25
    strh	r1, [r3, #0]
    add	r5, r0, #0
    cmp	r1, #1
    bls	.L_skip_39
    add	r0, sp, #260
    add	r4, sp, #284
    movs	r1, #1
    strh	r1, [r3, #2]
    lsl	r2, r5, #24
    lsr	r2, r2, #25
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #3
    add	r1, r8
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldrb	r7, [r7, #0]
    lsr	r0, r7, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    movs	r5, #181
    lsl	r5, r5, #2
    add	r0, r6, r5
    add	r1, r1, r0
    add	r0, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    b	.L_skip_40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_39:
    add	r0, sp, #260
    mov	r1, r9
    strh	r1, [r3, #2]
    lsr	r2, r2, #25
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #3
    add	r1, r8
    movs	r2, #24
    bl	LoadDataInWordChuncks
.L_skip_40:
    ldr	r0, =0x0000F071
    add	r1, sp, #256
    movs	r2, #52
    bl	QueueDuelCommand
    ldr	r1, =DuelEngine
    ldr	r2, =0x00000351
    add	r1, r1, r2
    movs	r0, #65
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r2, =EffectContext
    ldr	r4, =0x000007CC
    add	r2, r2, r4
    ldrb	r3, [r2, #0]
    lsr	r1, r3, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r3
    b	.L_skip_45
    .ltorg
.L_skip_41:
    ldrb	r7, [r7, #0]
    lsl	r4, r7, #24
    lsr	r0, r4, #25
    cmp	r0, #1
    bls	.L_skip_42
    ldr	r5, =EffectContext_handler
    add	r3, r6, r5
    add	r1, r0, #0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r8
    add	r2, r1, #0
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #3
    movs	r4, #181
    lsl	r4, r4, #2
    add	r2, r6, r4
    add	r1, r1, r2
    ldr	r2, [r3, #0]
    bl	CallFunctionBxR2
    sub	r5, #14
    add	r1, r6, r5
    b	.L_skip_43
    .ltorg
.L_skip_42:
    ldr	r0, =EffectContext_handler
    add	r2, r6, r0
    lsr	r1, r4, #25
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r8
    ldr	r2, [r2, #0]
    movs	r1, #0
    bl	CallFunctionBxR2
    ldr	r2, =0x000007C6
    add	r1, r6, r2
.L_skip_43:
    strb	r0, [r1, #0]
    ldr	r2, =EffectContext
    ldr	r3, =0x000007C6
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_44
    b	.L_F_08023F06
.L_skip_44:
    ldr	r1, =DuelEngine
    ldr	r4, =0x00000351
    add	r1, r1, r4
    movs	r0, #64
    ldrb	r5, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    ldr	r0, =0x000007CC
    add	r2, r2, r0
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #20
.L_skip_45:
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_F_08023F06
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08024628:
    bl	HandleWinCondition
    cmp	r0, #0
    beq	.L_skip_46
    movs	r3, #241
    lsl	r3, r3, #3
    add	r2, r6, r3
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r5, [r2, #0]
    and	r0, r5
    strb	r0, [r2, #0]
    ldr	r0, =EffectContext_chain + CardChain_unk_241
    add	r2, r6, r0
    movs	r0, #0
    strb	r0, [r2, #0]
    ldr	r3, =EffectContext_chain + CardChain_unk_240_0
    add	r2, r6, r3
    add	r0, r1, #0
    ldrb	r5, [r2, #0]
    and	r0, r5
    strb	r0, [r2, #0]
    ldrb	r0, [r4, #0]
    and	r1, r0
    strb	r1, [r4, #0]
    ldr	r1, =EffectContext_unk_7BC_0
    add	r2, r6, r1
    ldr	r0, [r2, #0]
    ldr	r1, =~EffectContext_respond_step_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =DuelProgress
    ldr	r0, =0xFFFFFE01
    ldrh	r3, [r2, #0]
    and	r0, r3
    b	.L_skip_50
    .ltorg
.L_skip_46:
    ldr	r0, =DuelEngine
    ldr	r2, =0x00000351
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    blt	.L_skip_47
    b	.L_F_08023F06
.L_skip_47:
    movs	r0, #1
    ldrb	r3, [r4, #0]
    and	r0, r3
    movs	r1, #20
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_F_08023F06
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_080246B0:
    movs	r5, #251
    lsl	r5, r5, #3
    add	r5, r5, r6
    mov	sl, r5
    ldrb	r0, [r5, #0]
    movs	r1, #33
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_48
    ldr	r1, =EffectContext_chain + CardChain_unk_240_0
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r2, #193
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #60
    movs	r2, #33
    bl	QueueActionParams
.L_skip_48:
    mov	r3, sl
    ldrb	r0, [r3, #0]
    movs	r1, #32
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_49
    mov	r5, sl
    ldrb	r1, [r5, #0]
    movs	r0, #59
    movs	r2, #32
    bl	QueueActionParams
.L_skip_49:
    bl	HandleWinCondition
    cmp	r0, #0
    beq	.L_skip_51
    movs	r0, #241
    lsl	r0, r0, #3
    add	r2, r6, r0
.L_F_08024716:
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldr	r5, =EffectContext_chain + CardChain_unk_241
    add	r2, r6, r5
    movs	r0, #0
    strb	r0, [r2, #0]
    ldr	r0, =EffectContext_chain + CardChain_unk_240_0
    add	r2, r6, r0
    add	r0, r1, #0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldrb	r5, [r4, #0]
    and	r1, r5
    strb	r1, [r4, #0]
    ldr	r0, =EffectContext_unk_7BC_0
    add	r2, r6, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~EffectContext_respond_step_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =DuelProgress
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r2, #0]
    and	r0, r1
.L_skip_50:
    movs	r1, #18
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =Duelist
    ldr	r4, =0x00005634
    add	r3, r2, r4
    ldr	r0, [r3, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r5, =0x00005636
    add	r2, r2, r5
    ldr	r0, =0xFFFF807F
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    bl	.L_F_08023F06
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_51:
    ldr	r2, =EffectContext_chain + CardChain_unk_240_0
    add	r2, r2, r6
    mov	ip, r2
    ldrb	r3, [r2, #0]
    lsl	r5, r3, #24
    lsr	r0, r5, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r4, =0x00000306
    add	r1, r1, r4
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    cmp	r0, #0
    bge	.L_skip_52
    b	.L_skip_81
.L_skip_52:
    lsr	r0, r5, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r0, =0x00000305
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #3
    ble	.L_skip_53
    b	.L_skip_81
.L_skip_53:
    cmp	r0, #1
    bge	.L_skip_54
    b	.L_skip_81
.L_skip_54:
    ldr	r1, =Duelist
    mov	r8, r1
    mov	r3, sl
    ldrb	r2, [r3, #0]
    movs	r4, #127
    mov	r9, r4
    mov	r0, r9
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r4, =DUELIST_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_skip_55
    b	.L_skip_76
.L_skip_55:
    cmp	r0, #22
    beq	.L_skip_56
    b	.L_skip_80
.L_skip_56:
    movs	r7, #0
    mov	sl, r8
.L_loop_2:
    movs	r2, #0
    mov	r8, r2
    add	r3, r7, #1
    mov	r9, r3
.L_loop_3:
    movs	r0, #11
    mul	r0, r7
    add	r0, r8
    ldr	r1, =TargetSelect - Duelist
    add	r1, sl
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_62
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_62
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r6, #128
    lsr	r2, r4, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    mov	r1, sl
    add	r5, r0, r1
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_62
    ldr	r1, =card_number_to_id
    ldrh	r2, [r5, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ROYAL_MAGICAL_LIBRARY
    cmp	r1, r0
    beq	.L_skip_60
    cmp	r1, r0
    bgt	.L_skip_57
    sub	r0, #10
    cmp	r1, r0
    blt	.L_skip_62
    add	r0, #1
    cmp	r1, r0
    ble	.L_skip_60
    add	r0, #4
    b	.L_skip_58
    .ltorg
.L_skip_57:
    ldr	r0, =CARD_TOWER_OF_BABEL
    cmp	r1, r0
    beq	.L_skip_61
    cmp	r1, r0
    bgt	.L_skip_59
    sub	r0, #73
.L_skip_58:
    cmp	r1, r0
    beq	.L_skip_60
    b	.L_skip_62
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_59:
    ldr	r0, =CARD_BLAST_MAGICIAN
    cmp	r1, r0
    bne	.L_skip_62
.L_skip_60:
    add	r0, r4, #0
    bl	QueueAddSpellCounter
    b	.L_skip_62
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_61:
    add	r0, r4, #0
    movs	r1, #33
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_62
    add	r0, r4, #0
    bl	QueueAddSpellCounter
    cmp	r0, #4
    bne	.L_skip_62
    add	r0, r7, #0
    add	r1, r4, #0
    bl	QueueShowSummonFromHand
    ldr	r0, [r5, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r6, r0
    lsr	r0, r6, #7
    add	r2, r4, #0
    add	r1, r2, #0
    bl	DestroyCard
    ldr	r0, =EffectContext
    ldr	r3, =EffectContext_respond_to
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00000BB8
    bl	InflictDamage
.L_skip_62:
    movs	r4, #1
    add	r8, r4
    mov	r5, r8
    cmp	r5, #9
    bgt	.L_skip_63
    b	.L_loop_3
.L_skip_63:
    mov	r7, r9
    cmp	r7, #1
    bgt	.L_skip_64
    b	.L_loop_2
.L_skip_64:
    ldr	r3, =Duelist
    ldr	r2, =EffectContext
    ldr	r0, =EffectContext_chain + CardChain_unk_240_0
    add	r0, r0, r2
    mov	r9, r0
    ldrb	r1, [r0, #0]
    lsl	r5, r1, #24
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r2
    movs	r4, #193
    lsl	r4, r4, #2
    mov	r8, r4
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r0, r0, r3
    ldrh	r0, [r0, #20]
    lsl	r0, r0, #18
    lsr	r0, r0, #25
    add	r7, r2, #0
    add	r4, r3, #0
    cmp	r0, #126
    bhi	.L_skip_65
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r1, #193
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r2, r0, #0
    mul	r2, r6
    add	r2, r2, r4
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r0, r0, r4
    ldrh	r0, [r0, #20]
    lsl	r1, r0, #18
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =0xFFFFC07F
    ldrh	r5, [r2, #20]
    and	r0, r5
    orr	r0, r1
    strh	r0, [r2, #20]
.L_skip_65:
    ldr	r3, =card_stats
    movs	r1, #251
    lsl	r1, r1, #3
    add	r0, r7, r1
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
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    sub	r0, #2
    cmp	r0, #4
    bls	.L_skip_66
    b	.L_skip_68
.L_skip_66:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case_5
    .word .L_case
    .word .L_case_3
    .word .L_case_4
    .word .L_case_2
.L_case:
    ldr	r2, =0x00000544
    add	r0, r7, r2
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r1, r0
    add	r1, r1, r4
    movs	r0, #128
    ldrb	r5, [r1, #25]
    orr	r0, r5
    strb	r0, [r1, #25]
    b	.L_skip_69
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r1, =0x00000544
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r2, #193
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r1, r0
    add	r1, r1, r4
    movs	r0, #1
    ldrb	r3, [r1, #26]
    orr	r0, r3
    strb	r0, [r1, #26]
    b	.L_skip_69
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r5, =0x00000544
    add	r0, r7, r5
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r1, #193
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r1, r0
    add	r1, r1, r4
    movs	r0, #2
    b	.L_skip_67
    .ltorg
.L_case_4:
    ldr	r3, =0x00000544
    add	r0, r7, r3
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r5, #193
    lsl	r5, r5, #2
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r1, r0
    add	r1, r1, r4
    movs	r0, #4
.L_skip_67:
    ldrb	r2, [r1, #26]
    orr	r0, r2
    strb	r0, [r1, #26]
    b	.L_skip_69
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r3, =0x00000544
    add	r0, r7, r3
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r5, #193
    lsl	r5, r5, #2
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r1, r0
    add	r1, r1, r4
    movs	r0, #64
    ldrb	r2, [r1, #25]
    orr	r0, r2
    strb	r0, [r1, #25]
    b	.L_skip_69
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_68:
    mov	r5, r9
    ldrb	r5, [r5, #0]
    lsl	r3, r5, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r0, r0, r4
    ldrb	r0, [r0, #25]
    lsl	r0, r0, #26
    lsr	r0, r0, #29
    cmp	r0, #6
    bhi	.L_skip_69
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r2, r0, #0
    mul	r2, r6
    add	r2, r2, r4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r0, r0, r4
    ldrb	r0, [r0, #25]
    lsl	r1, r0, #26
    lsr	r1, r1, #29
    add	r1, #1
    movs	r0, #7
    and	r1, r0
    lsl	r1, r1, #3
    movs	r0, #57
    neg	r0, r0
    ldrb	r3, [r2, #25]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #25]
.L_skip_69:
    ldr	r3, =card_number_to_id
    movs	r5, #251
    lsl	r5, r5, #3
    add	r0, r7, r5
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_FUSION_GATE
    cmp	r1, r0
    beq	.L_skip_74
    cmp	r1, r0
    bgt	.L_skip_70
    ldr	r0, =CARD_POLYMERIZATION
    cmp	r1, r0
    beq	.L_skip_73
    add	r0, #30
    cmp	r1, r0
    beq	.L_skip_73
    b	.L_skip_81
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_70:
    ldr	r0, =CARD_POWER_BOND
    cmp	r1, r0
    beq	.L_skip_73
    cmp	r1, r0
    bge	.L_skip_71
    b	.L_skip_81
.L_skip_71:
    add	r0, #35
    cmp	r1, r0
    ble	.L_skip_72
    b	.L_skip_81
.L_skip_72:
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_73
    b	.L_skip_81
.L_skip_73:
    ldr	r2, =EffectContext
    ldr	r1, =EffectContext_chain + CardChain_unk_240_0
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r2
    movs	r2, #193
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r1, r0
    add	r1, r1, r4
    movs	r0, #4
    ldrb	r3, [r1, #25]
    orr	r0, r3
    strb	r0, [r1, #25]
    b	.L_skip_81
    .ltorg
.L_skip_74:
    ldr	r5, =0x00000544
    add	r0, r7, r5
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    ldr	r1, =0x00000305
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #6
    beq	.L_skip_75
    b	.L_skip_81
.L_skip_75:
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r2
    add	r1, r1, r4
    movs	r0, #4
    ldrb	r4, [r1, #25]
    orr	r0, r4
    strb	r0, [r1, #25]
    b	.L_skip_81
    .ltorg
.L_skip_76:
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r7, #193
    lsl	r7, r7, #2
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r8
    ldr	r0, [r0, #20]
    lsl	r0, r0, #11
    lsr	r0, r0, #25
    cmp	r0, #126
    bhi	.L_skip_77
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r1, r7, #0
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r3, r0, #0
    mul	r3, r4
    add	r3, r8
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r2, r7, #0
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r8
    ldr	r0, [r0, #20]
    lsl	r0, r0, #11
    lsr	r0, r0, #25
    add	r0, #1
    mov	r5, r9
    and	r0, r5
    lsl	r0, r0, #14
    ldr	r1, [r3, #20]
    ldr	r2, =0xFFE03FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #20]
.L_skip_77:
    mov	r0, sl
    ldrb	r2, [r0, #0]
    mov	r0, r9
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
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #1
    beq	.L_skip_78
    cmp	r0, #4
    bne	.L_skip_79
    mov	r2, ip
    ldrb	r2, [r2, #0]
    lsr	r1, r2, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r8
    movs	r0, #64
    ldrb	r3, [r1, #26]
    orr	r0, r3
    strb	r0, [r1, #26]
    b	.L_skip_81
    .ltorg
.L_skip_78:
    mov	r5, ip
    ldrb	r5, [r5, #0]
    lsr	r1, r5, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r8
    movs	r0, #128
    ldrb	r2, [r1, #26]
    orr	r0, r2
    strb	r0, [r1, #26]
    b	.L_skip_81
.L_skip_79:
    mov	r5, ip
    ldrb	r5, [r5, #0]
    lsl	r3, r5, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r8
    ldrb	r0, [r0, #26]
    lsl	r0, r0, #26
    lsr	r0, r0, #29
    cmp	r0, #6
    bhi	.L_skip_81
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r2, r0, #0
    mul	r2, r4
    add	r2, r8
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r8
    ldrb	r0, [r0, #26]
    lsl	r1, r0, #26
    lsr	r1, r1, #29
    add	r1, #1
    movs	r0, #7
    and	r1, r0
    lsl	r1, r1, #3
    movs	r0, #57
    neg	r0, r0
    ldrb	r3, [r2, #26]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #26]
    b	.L_skip_81
.L_skip_80:
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r1, #193
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r8
    ldrb	r0, [r0, #20]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r0, #126
    bhi	.L_skip_81
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r2, #193
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    add	r2, r0, #0
    mul	r2, r4
    add	r2, r8
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r8
    ldrb	r0, [r0, #20]
    lsl	r1, r0, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    ldrb	r4, [r2, #20]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r2, #20]
.L_skip_81:
    ldr	r5, =EffectContext
    ldr	r0, =0x000007CE
    add	r4, r5, r0
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_82
    movs	r0, #0
    bl	GainFromSolemnWishes
.L_skip_82:
    movs	r0, #2
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_83
    movs	r0, #1
    bl	GainFromSolemnWishes
.L_skip_83:
    ldr	r2, =0x000007CC
    add	r0, r5, r2
    movs	r1, #1
    ldrb	r3, [r0, #0]
    and	r1, r3
    movs	r2, #200
    orr	r1, r2
    strb	r1, [r0, #0]
    bl	.L_F_08023F06
    .ltorg
.L_F_08024F14:
    movs	r0, #32
    bl	QueueAction
    ldr	r5, =0x00000544
    add	r3, r6, r5
    ldrb	r2, [r3, #0]
    lsr	r1, r2, #1
    sub	r1, #1
    lsl	r1, r1, #1
    movs	r5, #1
    add	r0, r5, #0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r1, #254
    and	r0, r1
    cmp	r0, #0
    beq	.L_F_08024F4C
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #2
.L_F_08024F40:
    orr	r0, r1
    strb	r0, [r4, #0]
    bl	.L_F_08023F06
    .ltorg
.L_F_08024F4C:
    ldr	r4, =EffectContext
    ldr	r2, =0x000007CC
    add	r1, r4, r2
    movs	r0, #1
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    bl	CleanupCardActions
    movs	r7, #0
    ldr	r5, =EffectContext_chain + CardChain_unk_241
    add	r4, r4, r5
    ldrb	r4, [r4, #0]
    cmp	r7, r4
    bge	.L_skip_88
    ldr	r0, =Duelist
    mov	sl, r0
    movs	r1, #127
    mov	r9, r1
    movs	r2, #0
    mov	r8, r2
.L_loop_4:
    ldr	r0, =EffectContext + EffectContext_chain
    mov	r3, r8
    add	r5, r3, r0
    add	r0, r5, #0
    bl	GoesToGraveyardAfterChain
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_87
    ldr	r6, =0x00000201
    movs	r0, #16
    ldrb	r4, [r5, #2]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_84
    movs	r0, #64
    orr	r6, r0
.L_skip_84:
    ldrh	r4, [r5, #0]
    lsl	r3, r4, #23
    lsr	r1, r3, #24
    mov	r0, r9
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, sl
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r9
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_86
    cmp	r1, #5
    bgt	.L_skip_85
    cmp	r1, #0
    beq	.L_skip_86
    b	.L_skip_87
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_85:
    cmp	r1, #10
    bne	.L_skip_87
.L_skip_86:
    lsl	r0, r4, #23
    lsr	r0, r0, #24
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    orr	r6, r1
    add	r1, r6, #0
    movs	r2, #255
    bl	SendCardToGraveyard
.L_skip_87:
    movs	r5, #24
    add	r8, r5
    add	r7, #1
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_chain + CardChain_unk_241
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r7, r0
    blt	.L_loop_4
.L_skip_88:
    bl	ProcessCardActions
.L_F_08025020:
    movs	r0, #0
.L_F_08025022:
    add	sp, #308
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
