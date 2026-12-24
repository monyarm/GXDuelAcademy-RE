.file "changeNegatedCardEffect.S"
.thumb
ChangeNegatedCardEffect:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r7, r0, #0
    str	r2, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	ip, r1
    mov	r9, ip
    ldr	r3, =card_number_to_id
    ldr	r2, =Duelist
    movs	r4, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    mov	sl, r0
    add	r0, r7, #0
    mov	r5, sl
    and	r0, r5
    asr	r0, r0, #7
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r5, r1, r2
    ldrh	r6, [r5, #36]
    lsl	r0, r6, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r3, [r0, #0]
    ldr	r0, =CARD_EMBODIMENT_OF_APOPHIS
    mov	r8, r2
    cmp	r3, r0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r3, r0
    bgt	.L_skip_3
    ldr	r0, =CARD_SNATCH_STEAL
    cmp	r3, r0
    beq	.L_skip_4
    ldr	r0, =CARD_GROUND_COLLAPSE
    cmp	r3, r0
    beq	.L_skip_5
    b	.L_skip_6
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_ORD_5935
    cmp	r3, r0
    bne	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    cmp	r3, r0
    bgt	.L_skip_8
    sub	r0, #249
    cmp	r3, r0
    bne	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_RED_GADGET_STRONGHOLD
    cmp	r3, r0
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    add	r1, r5, #0
    add	r1, #60
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    bne	.L_skip_12
    b	.L_skip_6
.L_skip_12:
    add	r6, r0, #0
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    mov	r2, sl
    and	r0, r2
    asr	r0, r0, #7
    ldr	r3, =DUELIST_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r2, r0, #12
    lsr	r1, r2, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    b	.L_skip_6
.L_skip_13:
    ldr	r1, [r5, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, sl
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r3, r0, #23
    mov	r0, ip
    cmp	r0, #0
    beq	.L_skip_14
    movs	r0, #1
    sub	r3, r0, r3
.L_skip_14:
    lsr	r1, r2, #24
    mov	r0, sl
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    cmp	r3, r0
    bne	.L_skip_15
    b	.L_skip_6
.L_skip_15:
    lsl	r0, r3, #1
    ldr	r1, [sp, #0]
    add	r4, r0, r1
    ldrh	r1, [r4, #0]
    add	r0, r3, #0
    bl	FindFreeMonsterZone
    movs	r1, #1
    neg	r1, r1
    cmp	r0, r1
    bne	.L_skip_16
    ldr	r0, [r5, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, sl
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    lsl	r2, r7, #16
    lsr	r2, r2, #16
    add	r0, r6, #0
    bl	SendCardToGraveyard
    b	.L_skip_6
    .ltorg
.L_skip_16:
    ldrh	r1, [r4, #0]
    add	r0, r6, #0
    bl	SwitchControl
    ldrh	r2, [r4, #0]
    orr	r0, r2
    strh	r0, [r4, #0]
    b	.L_skip_6
.L_skip_5:
    add	r2, r5, #0
    add	r2, #62
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #28
    movs	r6, #0
    cmp	r0, #0
    bne	.L_skip_17
    b	.L_skip_6
.L_skip_17:
    movs	r0, #128
    mov	sl, r0
    add	r7, r5, #0
    add	r5, r2, #0
    add	r4, r1, #0
.L_loop:
    mov	r0, r8
    add	r0, #64
    add	r0, r4, r0
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    cmp	r1, #3
    bne	.L_skip_18
    ldr	r0, [r7, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, sl
    and	r1, r0
    movs	r0, #35
    cmp	r1, #0
    beq	.L_skip_19
    ldr	r0, =0x00008023
.L_skip_19:
    movs	r2, #0
    mov	r1, r9
    cmp	r1, #0
    bne	.L_skip_20
    movs	r2, #1
.L_skip_20:
    add	r1, r3, #0
    bl	QueueActionParams
.L_skip_18:
    add	r4, #2
    add	r6, #1
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    cmp	r6, r0
    blt	.L_loop
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r3, #127
    add	r0, r7, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r4, #128
    add	r0, r7, #0
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r8, r1
    mov	r5, r8
    ldr	r0, [r5, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip_6
    mov	r6, r9
    cmp	r6, #0
    beq	.L_skip_6
    add	r1, r0, #0
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r4, r0, #23
    lsl	r0, r4, #1
    ldr	r1, [sp, #0]
    add	r6, r0, r1
    ldrh	r1, [r6, #0]
    add	r0, r4, #0
    bl	FindFreeSpellTrapZone
    add	r5, r0, #0
    movs	r0, #1
    neg	r0, r0
    cmp	r5, r0
    bne	.L_skip_21
    lsl	r1, r4, #15
    movs	r0, #65
    orr	r1, r0
    lsl	r2, r7, #16
    lsr	r2, r2, #16
    add	r0, r7, #0
    bl	SendCardToGraveyard
    b	.L_skip_6
    .ltorg
.L_skip_21:
    lsl	r1, r4, #15
    movs	r0, #63
    and	r0, r5
    lsl	r0, r0, #4
    movs	r2, #160
    lsl	r2, r2, #5
    orr	r0, r2
    orr	r1, r0
    mov	r0, r8
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    movs	r4, #1
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    orr	r1, r0
    add	r0, r7, #0
    bl	ActionMoveCard
    add	r0, r5, #5
    lsl	r4, r0
    ldrh	r2, [r6, #0]
    orr	r4, r2
    strh	r4, [r6, #0]
    b	.L_skip_6
.L_skip_11:
    ldr	r0, [r5, #48]
    lsl	r2, r0, #12
    lsr	r1, r2, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    mov	r3, r9
    cmp	r3, #0
    beq	.L_skip_6
    add	r0, r1, #0
    mov	r1, sl
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    lsl	r2, r7, #16
    lsr	r2, r2, #16
    add	r0, r7, #0
    bl	SendCardToGraveyard
.L_skip_6:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
