.file "conditionFuhRinKaZan.S"
.thumb
ConditionFuhRinKaZan:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	sl, r0
    str	r1, [sp, #0]
    movs	r5, #0
    movs	r7, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
.L_loop_2:
    movs	r6, #0
    add	r0, r7, #1
    mov	r8, r0
.L_loop:
    movs	r0, #11
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r9
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    add	r0, r4, #0
    movs	r1, #6
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #1
    orr	r5, r0
.L_skip_2:
    add	r0, r4, #0
    movs	r1, #3
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #2
    orr	r5, r0
.L_skip_3:
    add	r0, r4, #0
    movs	r1, #4
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #4
    orr	r5, r0
.L_skip_4:
    add	r0, r4, #0
    movs	r1, #5
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #8
    orr	r5, r0
.L_skip:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    mov	r7, r8
    cmp	r7, #1
    ble	.L_loop_2
    cmp	r5, #15
    bne	.L_skip_5
    mov	r0, sl
    ldr	r1, [sp, #0]
    bl	F_080373A8
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
.L_skip_5:
    movs	r0, #0
    b	.L_skip_7
    .ltorg
.L_skip_6:
    movs	r0, #1
.L_skip_7:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
