.file "_F_0806B5D0.S"
.thumb
F_0806B5D0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #256
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r8, r3
    lsl	r0, r1, #8
    lsr	r6, r0, #24
    lsr	r7, r1, #24
    ldr	r5, =Duelist
    ldr	r0, =0x00005654
    add	r3, r5, r0
    ldrb	r2, [r3, #0]
    cmp	r2, #1
    beq	.L_skip
    cmp	r2, #1
    bgt	.L_skip_2
    cmp	r2, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r2, #2
    beq	.L_skip_5
    cmp	r2, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_4
.L_skip_3:
    cmp	r6, #0
    bne	.L_skip_8
    b	.L_skip_4
.L_skip_8:
    ldr	r0, =EffectContext
    ldr	r4, =EffectContext_unk_804
    add	r1, r0, r4
    strb	r2, [r1, #0]
    ldr	r1, =EffectContext_unk_805
    add	r0, r0, r1
    strb	r6, [r0, #0]
    ldrb	r0, [r3, #0]
    add	r0, #1
    strb	r0, [r3, #0]
    movs	r0, #0
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r4, #0
    beq	.L_skip_10
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_unk_805
    add	r6, r0, r2
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    bne	.L_skip_11
    b	.L_skip_4
.L_skip_11:
    ldr	r0, =DUELIST_SIZE
    add	r1, r4, #0
    mul	r1, r0
    add	r1, r1, r5
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip_12
    b	.L_skip_4
.L_skip_12:
    movs	r1, #1
    neg	r1, r1
    movs	r0, #0
    bl	F_0807303C
    add	r1, r0, #0
    cmp	r1, #255
    bne	.L_skip_13
    b	.L_skip_4
.L_skip_13:
    add	r0, r4, #0
    mov	r2, r8
    bl	F_08019598
    ldrb	r0, [r6, #0]
    sub	r0, #1
    strb	r0, [r6, #0]
    movs	r0, #0
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    cmp	r6, #1
    ble	.L_skip_14
    ldr	r1, =str_discard_6_d_7_cards_from_your_hand
    mov	r0, sp
    add	r2, r6, #0
    bl	ReplaceNumberInTemplate
    mov	r0, sp
    bl	AskQuestion
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r0, =str_discard_hand
    bl	AskQuestion
    b	.L_skip_15
    .ltorg
.L_skip_5:
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    movs	r4, #0
    b	.L_skip_16
.L_loop:
    ldr	r1, =Duelist_hand
    add	r0, r5, r1
    add	r0, r4, r0
    ldrb	r0, [r0, #0]
    cmp	r0, r7
    beq	.L_skip_17
    bl	RemoveCardFromEffectRegister
.L_skip_17:
    add	r4, #1
.L_skip_16:
    ldrb	r2, [r5, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    ldrb	r2, [r5, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r4, r0
    blt	.L_loop
    bl	F_0800B858
    cmp	r0, #0
    beq	.L_skip_4
    bl	F_0800B858
    cmp	r6, r0
    ble	.L_skip_18
    bl	F_0800B858
    add	r6, r0, #0
.L_skip_18:
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r1, r6, #0
    add	r2, r4, #0
    movs	r3, #1
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r2, #0]
    and	r0, r4
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_15:
    ldr	r0, =Duelist
    ldr	r1, =0x00005654
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    movs	r0, #0
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    bl	CleanupCardActions
    cmp	r6, #0
    ble	.L_skip_19
    ldr	r5, =DuelState
    add	r4, r6, #0
.L_loop_2:
    ldr	r0, [r5, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    movs	r1, #1
    movs	r2, #255
    bl	SendCardToGraveyard
    add	r5, #4
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop_2
.L_skip_19:
    bl	ProcessCardActions
.L_skip_4:
    movs	r0, #1
.L_skip_9:
    add	sp, #256
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
