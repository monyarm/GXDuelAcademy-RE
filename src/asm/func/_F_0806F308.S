.file "_F_0806F308.S"
.thumb
F_0806F308:
    push	{r4, r5, r6, lr}
    sub	sp, #8
    ldr	r4, =MonsterRecord
    add	r6, r4, #0
    add	r6, #94
    ldrh	r1, [r6, #0]
    lsl	r0, r1, #19
    lsr	r5, r0, #25
    cmp	r5, #0
    beq	.L_skip
    cmp	r5, #1
    beq	.L_skip_2
    movs	r0, #1
    b	.L_skip_3
    .ltorg
.L_skip:
    ldrb	r2, [r4, #3]
    lsl	r0, r2, #31
    movs	r2, #57
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x00008039
.L_skip_4:
    ldrb	r1, [r4, #2]
    add	r0, r2, #0
    movs	r2, #1
    bl	QueueActionParams
    ldrb	r1, [r4, #2]
    movs	r0, #85
    movs	r2, #1
    bl	QueueActionParams
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_skip_5
    .ltorg
.L_skip_2:
    ldrb	r1, [r4, #3]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #2]
    ldrb	r6, [r6, #0]
    lsl	r2, r6, #26
    lsr	r2, r2, #28
    add	r3, r4, #0
    add	r3, #92
    ldrh	r3, [r3, #0]
    bl	F_0806CE2C
    cmp	r0, #0
    beq	.L_skip_5
    add	r1, r4, #0
    add	r1, #95
    movs	r0, #31
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldrh	r0, [r4, #0]
    bl	IsFlipEffectMonster
    cmp	r0, #0
    beq	.L_skip_6
    ldrb	r1, [r4, #3]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #2]
    bl	F_08031070
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =CARD_ROYAL_COMMAND
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	CountCardInZones
    cmp	r0, #0
    bne	.L_skip_6
    ldrb	r2, [r4, #3]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    and	r0, r5
    lsl	r0, r0, #31
    ldrb	r1, [r4, #2]
    movs	r2, #230
    lsl	r2, r2, #20
    orr	r2, r1
    orr	r0, r2
    bl	TriggerCardEffectEventAtLocation
.L_skip_6:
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
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_5:
    movs	r0, #0
.L_skip_3:
    add	sp, #8
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
