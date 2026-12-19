.file "_F_080373A8.S"
.thumb
F_080373A8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r7, r0, #0
    str	r1, [sp, #0]
    movs	r4, #0
    movs	r3, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrb	r0, [r7, #0]
    lsl	r2, r0, #31
    movs	r1, #1
    ldr	r6, =TargetSelect - PlayerDuelData
    add	r6, r9
    mov	r8, r0
    movs	r5, #11
.L_loop:
    lsr	r0, r2, #31
    sub	r0, r1, r0
    mul	r0, r5
    add	r0, r3, r0
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip
    orr	r4, r1
.L_skip:
    add	r3, #1
    cmp	r3, #4
    bgt	.L_skip_2
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_loop
.L_skip_2:
    movs	r3, #0
    movs	r0, #2
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r6, =PlayerDuelData
    mov	r1, r8
    lsl	r1, r1, #31
    mov	ip, r1
    ldr	r0, =card_stats
    mov	sl, r0
    movs	r5, #2
.L_loop_2:
    mov	r0, ip
    lsr	r1, r0, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #11
    mul	r0, r1
    add	r0, r3, r0
    ldr	r1, =TargetSelect
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_4
    cmp	r3, #4
    ble	.L_skip_5
    orr	r4, r5
    lsl	r0, r4, #16
    lsr	r4, r0, #16
.L_skip_5:
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, sl
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bgt	.L_skip_4
    cmp	r0, #21
    blt	.L_skip_4
    orr	r4, r5
    lsl	r0, r4, #16
    lsr	r4, r0, #16
.L_skip_4:
    add	r3, #1
    cmp	r3, #10
    bgt	.L_skip_3
    movs	r0, #2
    and	r0, r4
    cmp	r0, #0
    beq	.L_loop_2
.L_skip_3:
    mov	r1, r8
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r5
    add	r1, r9
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #1
    bls	.L_skip_6
    movs	r0, #4
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
.L_skip_6:
    add	r0, r7, #0
    ldr	r1, [sp, #0]
    bl	ConditionCanDraw
    cmp	r0, #0
    beq	.L_skip_7
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    mul	r0, r5
    add	r0, r9
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #1
    bls	.L_skip_7
    movs	r0, #8
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
.L_skip_7:
    add	r0, r4, #0
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
