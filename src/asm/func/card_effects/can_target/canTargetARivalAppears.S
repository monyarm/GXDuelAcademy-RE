.file "canTargetARivalAppears.S"
.thumb
CanTargetARivalAppears:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    cmp	r6, #255
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r2, =PlayerDuelData
    movs	r7, #127
    add	r0, r6, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r6, #0
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r4
    mov	r4, r8
    mul	r4, r0
    add	r0, r4, #0
    add	r1, r1, r0
    add	r1, r1, r2
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    mov	r9, r2
    cmp	r0, #0
    bge	.L_skip_2
    ldr	r0, [r1, #48]
    lsl	r4, r0, #12
    lsr	r1, r4, #24
    add	r0, r3, #0
    and	r0, r1
    lsl	r0, r0, #16
    ldr	r1, [sp, #0]
    ldrb	r2, [r1, #0]
    lsl	r5, r2, #31
    lsr	r0, r0, #23
    lsr	r1, r5, #31
    add	r3, r2, #0
    cmp	r0, r1
    beq	.L_skip_2
    lsr	r1, r4, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_2
    .ltorg
.L_loop:
    movs	r0, #1
    b	.L_skip_4
.L_skip_3:
    movs	r7, #0
    lsr	r0, r5, #31
    mov	r1, r8
    mul	r1, r0
    add	r1, r9
    ldrb	r4, [r1, #27]
    lsr	r2, r4, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r7, r0
    bge	.L_skip_2
    mov	r5, r8
    movs	r0, #128
    mov	sl, r0
.L_loop_2:
    lsl	r0, r3, #31
    lsr	r1, r0, #31
    mul	r1, r5
    add	r1, r7, r1
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r2, r9
    mov	r8, r2
    add	r1, r8
    ldrb	r4, [r1, #0]
    lsr	r0, r0, #31
    add	r1, r4, #0
    bl	F_0806DCC0
    cmp	r0, #0
    beq	.L_skip_5
    add	r0, r6, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    mov	r2, sl
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #28
    add	r1, r4, #0
    movs	r0, #127
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    mov	r1, sl
    and	r4, r1
    asr	r1, r4, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r9
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    cmp	r2, r0
    beq	.L_loop
.L_skip_5:
    add	r7, #1
    ldr	r2, [sp, #0]
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r5
    ldr	r4, =PlayerDuelData
    add	r1, r1, r4
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    ldr	r1, =0xFFFFD7DC
    add	r1, r8
    mov	r9, r1
    cmp	r7, r0
    blt	.L_loop_2
.L_skip_2:
    movs	r0, #0
.L_skip_4:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
