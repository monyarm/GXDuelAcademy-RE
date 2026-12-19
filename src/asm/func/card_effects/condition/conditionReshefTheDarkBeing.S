.file "conditionReshefTheDarkBeing.S"
.thumb
ConditionReshefTheDarkBeing:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    add	r4, r1, #0
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    bl	F_08010BEC
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip_2:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	ConditionOncePerTurn
    cmp	r0, #0
    beq	.L_skip
    movs	r4, #0
    ldr	r7, =PlayerDuelData
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r1
    mov	r1, r8
    mul	r1, r0
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    mov	ip, r3
    cmp	r4, r0
    bge	.L_skip
    mov	sl, r7
    mov	r6, r8
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r1, r7
    mov	r9, r1
.L_loop_2:
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r0, r4, r0
    add	r0, r9
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r6
    add	r0, r0, r1
    add	r0, sl
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #22
    bne	.L_skip_3
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    cmp	r2, r0
    bne	.L_loop
.L_skip_3:
    add	r4, #1
    mov	r3, ip
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r1, r8
    mul	r1, r0
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    blt	.L_loop_2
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
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
