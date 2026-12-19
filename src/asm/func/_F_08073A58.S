.file "_F_08073A58.S"
.thumb
F_08073A58:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    mov	r0, r9
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r6, #0
    bl	F_0801112C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r7, #0
    ldr	r3, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r0, r6, #0
    mul	r0, r4
    add	r2, r0, r3
    ldrb	r0, [r2, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r7, r0
    bge	.L_skip
    mov	sl, r4
    mov	r8, r2
.L_loop:
    mov	r0, sl
    mul	r0, r6
    add	r0, r7, r0
    ldr	r2, =PlayerDuelData
    ldr	r3, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r2, r3
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mov	r5, sl
    mul	r5, r1
    add	r1, r5, #0
    add	r0, r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r5, r0, #17
    ldr	r1, =card_number_to_id
    lsl	r0, r5, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_skip_2
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_08031070
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_080738B4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =card_stats
    lsl	r1, r5, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_3
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    cmp	r0, #3
    bne	.L_skip_3
    add	r0, r4, #0
    bl	F_0807375C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r0, r4, #0
    b	.L_return
.L_skip_2:
    add	r7, #1
    mov	r0, r8
    ldrb	r0, [r0, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    mov	r2, r8
    ldrb	r2, [r2, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r7, r0
    blt	.L_loop
.L_skip:
    movs	r0, #255
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
