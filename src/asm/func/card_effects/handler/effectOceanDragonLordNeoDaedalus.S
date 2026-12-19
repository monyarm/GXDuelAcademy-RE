.file "effectOceanDragonLordNeoDaedalus.S"
.thumb
EffectOceanDragonLordNeoDaedalus:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    bl	CleanupCardActions
    movs	r4, #0
    movs	r0, #1
    mov	r9, r0
    ldr	r1, =PlayerDuelData
    mov	sl, r1
.L_loop_3:
    movs	r5, #0
    mov	r3, sl
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    add	r0, r4, #0
    mul	r0, r7
    add	r0, r0, r3
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    add	r2, r4, #1
    mov	r8, r2
    cmp	r5, r1
    bge	.L_skip
.L_loop:
    add	r0, r4, #0
    mul	r0, r7
    add	r0, r5, r0
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r3, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_2
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    cmp	r3, r0
    beq	.L_skip_2
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    mov	r0, r9
    orr	r1, r0
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_2:
    add	r5, #1
    ldr	r3, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    add	r0, r4, #0
    mul	r0, r7
    add	r0, r0, r3
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r5, r1
    blt	.L_loop
.L_skip:
    movs	r0, #11
    mul	r0, r4
    ldr	r2, =TargetSelect
    add	r4, r0, r2
    movs	r5, #10
.L_loop_2:
    ldrb	r3, [r4, #0]
    cmp	r3, #255
    beq	.L_skip_3
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    cmp	r3, r0
    beq	.L_skip_3
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    mov	r0, r9
    orr	r1, r0
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_3:
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_2
    mov	r4, r8
    cmp	r4, #1
    ble	.L_loop_3
    bl	ProcessCardActions
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
