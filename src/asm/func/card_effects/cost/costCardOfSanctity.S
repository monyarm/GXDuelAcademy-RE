.file "costCardOfSanctity.S"
.thumb
CostCardOfSanctity:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r7, =PlayerDuelData
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r0, r4, r0
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #2
    bl	SendCardToGraveyard
    add	r4, #1
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
.L_skip:
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    blt	.L_loop
    movs	r4, #0
    ldr	r6, =TargetSelect
.L_loop_2:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_2
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    cmp	r1, r0
    beq	.L_skip_2
    movs	r0, #127
    and	r0, r1
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_2
    lsr	r2, r2, #24
    add	r0, r1, #0
    movs	r1, #2
    bl	SendCardToGraveyard
.L_skip_2:
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop_2
    bl	ProcessCardActions
    movs	r0, #1
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
