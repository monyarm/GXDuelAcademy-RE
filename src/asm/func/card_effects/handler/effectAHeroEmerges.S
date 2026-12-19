.file "effectAHeroEmerges.S"
.thumb
EffectAHeroEmerges:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r2, [r5, #2]
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    cmp	r4, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r6, =EffectContext
    ldr	r0, =0x000007C6
    add	r7, r6, r0
    ldrb	r0, [r7, #0]
    cmp	r0, #126
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r0, #126
    bgt	.L_skip_5
    cmp	r0, #125
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    cmp	r0, #127
    beq	.L_skip_8
    cmp	r0, #128
    beq	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    add	r0, r5, #0
    bl	ConditionAHeroEmerges
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    ldr	r1, =UnkRam_020204C7 - EffectContext
    add	r0, r6, r1
    strb	r4, [r0, #0]
    movs	r2, #249
    lsl	r2, r2, #3
    add	r0, r6, r2
    strb	r4, [r0, #0]
    ldr	r2, =PlayerDuelData
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #1
    bne	.L_skip_11
.L_loop:
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_11:
    ldrb	r0, [r7, #0]
    sub	r0, #1
    strb	r0, [r7, #0]
.L_skip_8:
    bl	F_080E5740
    ldr	r1, =EffectContext
    mov	r9, r1
    ldr	r2, =PlayerDuelData
    mov	r8, r2
    ldrb	r4, [r5, #0]
    lsl	r6, r4, #31
    lsr	r1, r6, #31
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    add	r2, r1, #0
    mul	r2, r7
    add	r2, r8
    ldrb	r1, [r2, #27]
    lsr	r3, r1, #7
    movs	r1, #63
    mov	sl, r1
    ldrb	r2, [r2, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r3
    bl	__modsi3
    ldr	r1, =UnkRam_020204C7 - EffectContext
    add	r1, r9
    strb	r0, [r1, #0]
    movs	r0, #1
    and	r0, r4
    movs	r2, #3
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r2, =0x00008003
.L_skip_12:
    lsr	r0, r6, #31
    mul	r0, r7
    ldrb	r1, [r1, #0]
    add	r0, r1, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r2, #0
    bl	F_08022084
    movs	r2, #249
    lsl	r2, r2, #3
    add	r2, r9
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r8
    ldrb	r0, [r1, #27]
    lsr	r3, r0, #7
    mov	r0, sl
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r3
    lsl	r0, r0, #1
    ldrb	r2, [r2, #0]
    cmp	r2, r0
    bge	.L_loop
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r1, =PlayerDuelData
    mov	r8, r1
    ldr	r2, =0x000007C7
    add	r1, r6, r2
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    ldrb	r1, [r1, #0]
    add	r0, r1, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    movs	r1, #249
    lsl	r1, r1, #3
    add	r4, r6, r1
    strb	r0, [r4, #0]
    movs	r0, #1
    and	r0, r2
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r2, =0x00008001
.L_skip_13:
    ldrb	r1, [r4, #0]
    add	r0, r2, #0
    bl	F_08022084
    movs	r6, #1
    movs	r1, #127
    ldrb	r2, [r4, #0]
    add	r0, r2, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    add	r0, r2, #0
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r4, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bgt	.L_skip_14
    cmp	r0, #21
    bge	.L_skip_15
.L_skip_14:
    add	r0, r4, #0
    bl	F_080DD328
    cmp	r0, #0
    beq	.L_skip_16
    movs	r6, #0
.L_skip_16:
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_DUST_SPIRIT
    cmp	r1, r0
    beq	.L_skip_17
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #32
    cmp	r1, r0
    bgt	.L_skip_19
    sub	r0, #9
    cmp	r1, r0
    blt	.L_skip_19
    b	.L_skip_17
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_TSUKUYOMI
    cmp	r1, r0
    bne	.L_skip_19
.L_skip_17:
    movs	r6, #0
.L_skip_19:
    cmp	r6, #0
    beq	.L_skip_15
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r4, =EffectContext
    movs	r1, #249
    lsl	r1, r1, #3
    add	r4, r4, r1
    ldrb	r1, [r4, #0]
    bl	F_0801AA84
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #0]
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #125
    b	.L_return
    .ltorg
.L_skip_15:
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r4, =EffectContext
    movs	r1, #249
    lsl	r1, r1, #3
    add	r4, r4, r1
    ldrb	r1, [r4, #0]
    bl	F_0801AAD4
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #0]
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    bl	F_08018518
    b	.L_skip_2
    .ltorg
.L_skip_7:
    movs	r0, #10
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
