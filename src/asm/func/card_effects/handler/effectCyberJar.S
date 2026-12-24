.file "effectCyberJar.S"
.thumb
EffectCyberJar:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r8, r0
    movs	r0, #8
    mov	r1, r8
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r5, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r5, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_3
    cmp	r0, #127
    bgt	.L_skip_4
    cmp	r0, #126
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r0, #128
    beq	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    bl	CleanupCardActions
    movs	r6, #0
    ldr	r3, =Duelist
    mov	r9, r3
.L_loop_2:
    add	r7, r6, #1
    movs	r0, #11
    add	r1, r6, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - Duelist
    add	r0, r9
    add	r4, r1, r0
    movs	r5, #4
.L_loop:
    ldrb	r3, [r4, #0]
    cmp	r3, #255
    beq	.L_skip_8
    mov	r6, r8
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    mov	r0, r8
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_8:
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    add	r6, r7, #0
    cmp	r6, #1
    ble	.L_loop_2
    bl	ProcessCardActions
    ldr	r2, =EffectContext
    ldr	r3, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    ldr	r4, =EffectContext_handler_counter
    add	r1, r2, r4
    movs	r4, #0
    strb	r0, [r1, #0]
    ldr	r0, =DUELIST_SIZE
    ldrb	r1, [r1, #0]
    mul	r1, r0
    add	r1, r1, r3
    ldrb	r6, [r1, #27]
    lsr	r3, r6, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r3
    movs	r3, #249
    lsl	r3, r3, #3
    add	r1, r2, r3
    strb	r0, [r1, #0]
    movs	r6, #146
    lsl	r6, r6, #4
    add	r2, r2, r6
    strh	r4, [r2, #0]
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r6, #0
    ldr	r3, =Duelist
    ldr	r2, =0x000007C7
    add	r0, r5, r2
    ldr	r1, =DUELIST_SIZE
    ldrb	r0, [r0, #0]
    mul	r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    mov	r9, r5
    mov	sl, r1
.L_loop_3:
    mov	r1, r9
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    mov	r1, sl
    mul	r1, r0
    add	r1, r6, r1
    ldr	r3, =Duelist
    ldr	r4, =Duelist_deck
    add	r2, r3, r4
    add	r1, r1, r2
    ldrb	r5, [r1, #0]
    movs	r2, #127
    and	r2, r5
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    mov	r3, sl
    mul	r3, r2
    add	r2, r3, #0
    add	r1, r1, r2
    ldr	r4, =Duelist
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r4, r1, #17
    movs	r7, #1
    add	r1, r5, #0
    bl	F_0801AB04
    ldr	r1, =card_stats
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_11
    movs	r0, #240
    lsl	r0, r0, #21
    and	r1, r0
    lsr	r0, r1, #25
    cmp	r0, #4
    bhi	.L_skip_11
    add	r0, r4, #0
    bl	IsSpiritMonster
    cmp	r0, #0
    bne	.L_skip_11
    add	r0, r4, #0
    bl	CannotBeSpecialSummoned
    cmp	r0, #0
    bne	.L_skip_11
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    bl	F_0806DCC0
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #146
    lsl	r0, r0, #4
    add	r0, r9
    ldrh	r1, [r0, #0]
    add	r2, r1, #1
    strh	r2, [r0, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r2, =EffectContext + EffectContext_handler_cards
    add	r1, r1, r2
    strb	r5, [r1, #0]
    movs	r7, #0
.L_skip_11:
    cmp	r7, #0
    beq	.L_skip_12
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r4, r8
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    add	r1, r5, #0
    bl	MoveCardToHand
    ldr	r1, =EffectContext + EffectContext_handler_location
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
.L_skip_12:
    add	r6, #1
    cmp	r6, #4
    bgt	.L_skip_10
    ldr	r3, =Duelist
    ldr	r2, =0x000007C7
    mov	r4, r9
    add	r0, r4, r2
    ldr	r1, =DUELIST_SIZE
    ldrb	r0, [r0, #0]
    mul	r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_3
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #146
    lsl	r0, r0, #4
    add	r6, r5, r0
    ldrh	r0, [r6, #0]
    add	r7, r0, #0
    cmp	r7, #0
    beq	.L_skip_13
    sub	r0, #1
    strh	r0, [r6, #0]
    ldr	r1, =0x000007C7
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    ldr	r2, =0x00000922
    add	r1, r5, r2
    ldrh	r6, [r6, #0]
    add	r1, r6, r1
    ldrb	r1, [r1, #0]
    movs	r2, #0
    movs	r3, #0
    bl	RecordSpecialSummonAskPosition
.L_skip_10:
    movs	r0, #126
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r4, =0x000007C7
    add	r3, r5, r4
    movs	r0, #1
    ldrb	r1, [r3, #0]
    sub	r0, r0, r1
    strb	r0, [r3, #0]
    ldr	r2, =Duelist
    ldr	r0, =DUELIST_SIZE
    ldrb	r4, [r3, #0]
    add	r1, r4, #0
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r4, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r4
    movs	r4, #249
    lsl	r4, r4, #3
    add	r1, r5, r4
    strb	r0, [r1, #0]
    strh	r7, [r6, #0]
    ldr	r6, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r2, r2, r6
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #30
    lsr	r0, r0, #31
    ldrb	r3, [r3, #0]
    cmp	r3, r0
    beq	.L_skip_14
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_14:
    movs	r0, #120
    b	.L_return
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
