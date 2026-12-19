.file "effectMorphingJar.S"
.thumb
EffectMorphingJar:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r9, r0
    movs	r0, #8
    mov	r1, r9
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r3, =PlayerDuelData
    mov	sl, r3
.L_loop_2:
    movs	r5, #0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r3, r4, #0
    mul	r3, r0
    mov	r0, sl
    add	r1, r3, r0
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r7, r4, #1
    cmp	r5, r0
    bge	.L_skip_3
    ldr	r1, =PlayerDuelData
    mov	r8, r1
    add	r6, r3, #0
    add	r4, r6, r1
.L_loop:
    add	r0, r5, r6
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    mov	r3, r9
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    movs	r1, #1
    bl	SendCardToGraveyard
    add	r5, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r5, r0
    blt	.L_loop
.L_skip_3:
    add	r4, r7, #0
    cmp	r4, #1
    ble	.L_loop_2
    bl	ProcessCardActions
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_2:
    mov	r3, r9
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r1, #5
    bl	F_0801B28C
    mov	r0, r9
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #5
    bl	F_0801B28C
    movs	r0, #10
    b	.L_return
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
