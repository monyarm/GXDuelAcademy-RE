.file "effectTheLawOfTheNormal.S"
.thumb
EffectTheLawOfTheNormal:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	CleanupCardActions
    movs	r5, #0
.L_loop_2:
    movs	r7, #0
    ldr	r4, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r3, r5, #0
    mul	r3, r0
    add	r2, r3, r4
    ldrb	r0, [r2, #27]
    lsr	r0, r0, #7
    mov	r8, r0
    movs	r0, #63
    ldrb	r1, [r2, #28]
    and	r0, r1
    lsl	r0, r0, #1
    mov	r1, r8
    orr	r0, r1
    cmp	r7, r0
    bge	.L_skip_2
    mov	r9, r4
    mov	sl, r3
    add	r4, r2, #0
    movs	r2, #1
    mov	r8, r2
.L_loop:
    mov	r3, sl
    add	r0, r7, r3
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    mov	r3, r8
    orr	r1, r3
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    add	r7, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r7, r0
    blt	.L_loop
.L_skip_2:
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_2
    movs	r5, #0
    ldr	r3, =PlayerDuelData
    mov	r9, r3
.L_loop_4:
    add	r0, r5, #1
    mov	r8, r0
    movs	r0, #11
    add	r1, r5, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, r9
    add	r5, r1, r0
    movs	r7, #10
.L_loop_3:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_3
    add	r0, r6, #0
    add	r1, r4, #0
    bl	CanTargetTheLawOfTheNormal
    cmp	r0, #0
    beq	.L_skip_3
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	SendCardToGraveyard
.L_skip_3:
    add	r5, #1
    sub	r7, #1
    cmp	r7, #0
    bge	.L_loop_3
    mov	r5, r8
    cmp	r5, #1
    ble	.L_loop_4
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
