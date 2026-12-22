.file "_F_0806EF38.S"
.thumb
F_0806EF38:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #40
    ldr	r0, =MonsterRecord
    mov	ip, r0
    ldrb	r1, [r0, #3]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	sl, r0
    mov	r2, ip
    ldr	r1, [r2, #4]
    lsr	r1, r1, #11
    movs	r0, #15
    ldrb	r3, [r2, #8]
    and	r0, r3
    lsl	r0, r0, #21
    orr	r0, r1
    lsl	r1, r0, #24
    lsr	r5, r1, #24
    lsl	r1, r0, #16
    lsr	r6, r1, #24
    lsr	r0, r0, #16
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r8, r0
    ldr	r4, =card_stats
    ldr	r3, =Duelist
    ldrb	r2, [r2, #2]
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
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    mov	r9, r0
    mov	r0, ip
    add	r0, #94
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    mov	r4, ip
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    bl	CleanupCardActions
    cmp	r5, #255
    beq	.L_skip_3
    add	r0, r5, #0
    movs	r1, #129
    movs	r2, #255
    bl	SendCardToGraveyard
    add	r0, r5, #0
    bl	F_0806EED4
    movs	r7, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r5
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
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =CARD_ORD_5306
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_4
    movs	r7, #1
.L_skip_4:
    movs	r0, #0
    mov	r1, r9
    cmp	r1, #3
    bne	.L_skip_5
    movs	r0, #1
.L_skip_5:
    and	r7, r0
    cmp	r7, #0
    beq	.L_skip_3
    ldr	r0, =MonsterRecord
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r5
    orr	r0, r1
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
.L_skip_3:
    cmp	r6, #255
    beq	.L_skip_6
    add	r0, r6, #0
    movs	r1, #129
    movs	r2, #255
    bl	SendCardToGraveyard
    add	r0, r6, #0
    bl	F_0806EED4
    movs	r5, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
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
    ldr	r1, =CARD_ORD_5306
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_7
    movs	r5, #1
.L_skip_7:
    movs	r0, #0
    mov	r2, r9
    cmp	r2, #3
    bne	.L_skip_8
    movs	r0, #1
.L_skip_8:
    and	r5, r0
    cmp	r5, #0
    beq	.L_skip_6
    ldr	r0, =MonsterRecord
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r6, r1
    orr	r0, r6
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
.L_skip_6:
    mov	r3, r8
    cmp	r3, #255
    beq	.L_skip_9
    mov	r0, r8
    movs	r1, #129
    movs	r2, #255
    bl	SendCardToGraveyard
    mov	r0, r8
    bl	F_0806EED4
    movs	r5, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    mov	r1, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    mov	r2, r8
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
    ldr	r1, =CARD_ORD_5306
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_10
    movs	r5, #1
.L_skip_10:
    movs	r0, #0
    mov	r3, r9
    cmp	r3, #3
    bne	.L_skip_11
    movs	r0, #1
.L_skip_11:
    and	r5, r0
    cmp	r5, #0
    beq	.L_skip_9
    ldr	r0, =MonsterRecord
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #31
    movs	r1, #228
    lsl	r1, r1, #21
    mov	r2, r8
    orr	r1, r2
    orr	r0, r1
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
.L_skip_9:
    bl	ProcessCardActions
    ldr	r4, =MonsterRecord
    ldrb	r0, [r4, #2]
    mov	r3, sl
    lsl	r1, r3, #15
    ldrb	r3, [r4, #3]
    lsr	r2, r3, #1
    movs	r3, #63
    and	r2, r3
    lsl	r2, r2, #4
    orr	r1, r2
    ldrb	r3, [r4, #5]
    lsl	r2, r3, #30
    lsr	r2, r2, #31
    lsl	r2, r2, #3
    orr	r1, r2
    movs	r2, #4
    and	r2, r3
    orr	r1, r2
    bl	F_080188AC
    movs	r0, #59
    mov	r1, sl
    cmp	r1, #0
    beq	.L_skip_12
    ldr	r0, =0x0000803B
.L_skip_12:
    ldrb	r1, [r4, #2]
    movs	r2, #8
    bl	QueueActionParams
    add	r3, r4, #0
    add	r3, #94
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    movs	r0, #0
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    .hword 0xF7A9
    .ifdef REGION_JP
    .hword 0xFB86, 0xE03B
    .else
    .hword 0xFA12, 0xE03B   @ @	<UNDEFINED> instruction: 0xfa12e03b
    .endif
.L_case_3:
    ldrb	r2, [r4, #5]
    lsl	r0, r2, #30
    cmp	r0, #0
    blt	.L_skip_15
    ldrb	r2, [r4, #2]
    mov	r0, sl
    movs	r1, #9
    bl	TriggerCardEffectEvent
    add	r2, r4, #0
    add	r2, #94
    ldr	r0, =0xFFFFE03F
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r3, #160
    lsl	r3, r3, #2
    add	r1, r3, #0
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    cmp	r5, #255
    beq	.L_skip_14
    cmp	r6, #255
    beq	.L_skip_14
    ldr	r0, =0x00001662
    movs	r1, #131
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    add	r6, sp, #36
    str	r6, [sp, #8]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	FindCardInZones
    add	r5, r0, #0
    cmp	r5, #0
    ble	.L_skip_14
    ldrb	r1, [r4, #3]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r6, #0]
    bl	F_0801AAA4
    ldrb	r2, [r4, #3]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    lsl	r1, r5, #1
    bl	DrawCards
    cmp	r0, #0
    beq	.L_skip_14
    ldrb	r4, [r4, #3]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    bl	F_080615CC
.L_skip_14:
    ldr	r2, =MonsterRecord
    add	r2, #94
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r3
.L_skip_16:
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #0
    b	.L_skip_13
    .ltorg
.L_case_4:
    .hword 0x78A1
    movs	r0, #85
    movs	r2, #1
.L_skip_17:
    bl	QueueActionParams
    add	r3, r4, #0
    add	r3, #94
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    add	r1, r4, #0
    add	r1, #95
    movs	r0, #31
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #0
    b	.L_skip_13
    .ltorg
.L_case_5:
    .hword 0x78E3
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #2]
    add	r5, r4, #0
    add	r5, #94
    ldrb	r3, [r5, #0]
    lsl	r2, r3, #26
    lsr	r2, r2, #28
    add	r3, r4, #0
    add	r3, #92
    ldrh	r3, [r3, #0]
    bl	F_0806CE2C
    cmp	r0, #0
    bne	.L_skip_19
    movs	r0, #0
    b	.L_skip_13
.L_skip_19:
    add	r1, r4, #0
    add	r1, #95
    movs	r0, #31
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_skip_18:
    strb	r0, [r1, #0]
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    movs	r0, #0
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_skip_13:
    add	sp, #40
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
