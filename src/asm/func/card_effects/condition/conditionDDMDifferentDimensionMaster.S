.file "conditionDDMDifferentDimensionMaster.S"
.thumb
ConditionDDMDifferentDimensionMaster:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r4, r0, #0
    add	r6, r1, #0
    bl	ConditionOncePerTurn
    cmp	r0, #0
    beq	.L_skip
    movs	r5, #0
    ldr	r0, =PlayerDuelData
    mov	sl, r0
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r9, r1
    mov	r1, r9
    mul	r1, r0
    add	r1, sl
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    mov	r8, r3
    cmp	r5, r0
    bge	.L_skip
    mov	ip, sl
    mov	r7, r9
.L_loop:
    lsl	r3, r3, #31
    lsr	r0, r3, #31
    mul	r0, r7
    add	r0, r5, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, ip
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r7
    add	r0, r0, r1
    add	r0, ip
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #22
    bne	.L_skip_2
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    cmp	r2, r0
    beq	.L_skip_2
    lsr	r0, r3, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r6, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r6, #0
    bl	ConditionDeckHasMatch
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip_2:
    add	r5, #1
    mov	r3, r8
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r1, r9
    mul	r1, r0
    add	r1, sl
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
