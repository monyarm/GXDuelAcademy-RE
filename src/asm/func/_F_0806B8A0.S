.file "_F_0806B8A0.S"
.thumb
F_0806B8A0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    add	r7, r0, #0
    ldr	r4, =PlayerDuelData
    ldr	r0, =0x00005654
    add	r5, r4, r0
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    movs	r0, #1
    cmp	r7, #0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =0x00008001
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r4, r0, r4
    ldrb	r2, [r4, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    ldrb	r3, [r4, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r0, #1
    beq	.L_skip_5
    cmp	r0, #1
    bgt	.L_skip_6
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_9
    .ltorg
.L_skip_6:
    cmp	r0, #2
    beq	.L_skip_10
    b	.L_skip_9
.L_skip_5:
    ldr	r1, =0x00002824
    add	r0, r4, r1
    ldrb	r1, [r0, #0]
    add	r0, r7, #0
    movs	r2, #255
    bl	F_08018518
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    bl	CleanupCardActions
    ldr	r2, =0x00002824
    add	r0, r4, r2
    ldrb	r0, [r0, #0]
    movs	r1, #1
    movs	r2, #255
    bl	SendCardToGraveyard
    ldr	r3, =0x00002825
    add	r0, r4, r3
    ldrb	r0, [r0, #0]
    movs	r1, #1
    movs	r2, #255
    bl	SendCardToGraveyard
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    bl	F_080E5740
    ldr	r5, =PlayerDuelData
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r4, r7, #0
    mul	r4, r1
    add	r2, r4, r5
    ldrb	r1, [r2, #27]
    lsr	r3, r1, #7
    movs	r1, #63
    ldrb	r2, [r2, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r3
    bl	__modsi3
    add	r0, r0, r4
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #1
    cmp	r7, #0
    beq	.L_skip_12
    ldr	r0, =0x00008001
.L_skip_12:
    add	r1, r4, #0
    bl	F_08022084
    ldr	r3, =UnkRam_020278A6 - PlayerDuelData
    add	r0, r5, r3
    strh	r4, [r0, #0]
    ldr	r0, =0x00005654
    add	r1, r5, r0
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    movs	r0, #0
    b	.L_skip_13
    .ltorg
.L_skip_2:
    cmp	r7, #0
    beq	.L_skip_14
    ldr	r1, =0x00005656
    add	r0, r4, r1
    ldrh	r1, [r0, #0]
    movs	r0, #0
    bl	F_0807303C
    ldr	r3, =DuelState
    movs	r1, #255
    and	r1, r0
    lsl	r1, r1, #11
    ldr	r0, [r3, #36]
    ldr	r2, =0xFFF807FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #36]
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    movs	r0, #0
    b	.L_skip_13
    .ltorg
.L_skip_14:
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    movs	r5, #0
    ldrb	r2, [r4, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    ldrb	r3, [r4, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r5, r0
    bge	.L_skip_15
    add	r6, r4, #0
    mov	r8, r5
    add	r2, r6, #0
.L_loop:
    mov	r1, r8
    add	r0, r5, r1
    ldr	r3, =0x00002824
    add	r1, r6, r3
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    ldr	r1, =0x00005656
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    beq	.L_skip_16
    add	r0, r4, #0
    str	r2, [sp, #0]
    bl	RemoveCardFromEffectRegister
    ldr	r2, [sp, #0]
.L_skip_16:
    add	r5, #1
    ldrb	r3, [r2, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r3, [r2, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r5, r0
    blt	.L_loop
.L_skip_15:
    bl	F_0800B858
    cmp	r0, #0
    bne	.L_skip_17
    movs	r0, #1
    sub	r0, r0, r7
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00005656
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    movs	r2, #1
    bl	F_08019598
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    movs	r1, #1
    add	r2, r4, #0
    movs	r3, #1
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r3, [r2, #31]
    and	r0, r3
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005654
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    movs	r0, #0
    b	.L_skip_13
    .ltorg
.L_skip_4:
    ldr	r5, =DuelState
    ldr	r1, [r5, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    bl	F_08022084
    ldr	r4, =PlayerDuelData
    ldr	r0, [r5, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldr	r2, =0x00005658
    add	r1, r4, r2
    strh	r0, [r1, #0]
    bl	CleanupCardActions
    ldr	r3, =UnkRam_020278A6 - PlayerDuelData
    add	r4, r4, r3
    movs	r5, #1
.L_loop_2:
    ldrh	r0, [r4, #0]
    movs	r1, #1
    movs	r2, #255
    bl	SendCardToGraveyard
    add	r4, #2
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_2
.L_skip_11:
    bl	ProcessCardActions
.L_skip_8:
    movs	r0, #1
.L_skip_13:
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
