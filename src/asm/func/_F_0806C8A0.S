.file "_F_0806C8A0.S"
.thumb
F_0806C8A0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    ldr	r4, =PlayerDuelData
    ldr	r0, =0x00005654
    add	r7, r4, r0
    ldrb	r0, [r7, #0]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    movs	r5, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r0, r6, #0
    mul	r0, r3
    add	r2, r0, r4
    ldrb	r1, [r2, #27]
    lsr	r1, r1, #7
    mov	r8, r1
    movs	r0, #63
    ldrb	r1, [r2, #28]
    and	r0, r1
    lsl	r0, r0, #1
    mov	r1, r8
    orr	r0, r1
    cmp	r5, r0
    blt	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    mov	r9, r4
    mov	r8, r3
    mov	sl, r7
    add	r7, r2, #0
.L_loop:
    mov	r0, r8
    mul	r0, r6
    add	r0, r5, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r3, r8
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r4, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_7
    add	r0, r6, #0
    add	r1, r2, #0
    bl	F_0806E7A8
    movs	r1, #2
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_7
    add	r0, r4, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_skip_7
    movs	r0, #3
    cmp	r6, #0
    beq	.L_skip_8
    ldr	r0, =0x00008003
.L_skip_8:
    lsl	r2, r5, #16
    lsr	r2, r2, #16
    movs	r1, #15
    bl	DrawDialogueNumber
    mov	r1, sl
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
.L_loop_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    add	r5, #1
    ldrb	r2, [r7, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    ldrb	r3, [r7, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r5, r0
    blt	.L_loop
    b	.L_skip_4
.L_skip:
    ldr	r0, =str_select_level_4_or_below_monster_to_set
    bl	AskQuestion
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #1
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loop_2
    ldr	r1, =0x00005668
    add	r0, r4, r1
    ldrb	r3, [r0, #0]
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r4, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_10
    add	r0, r6, #0
    add	r1, r3, #0
    bl	F_0806E7A8
    movs	r1, #6
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_10
    add	r0, r4, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_skip_10
.L_skip_9:
    ldrb	r0, [r7, #0]
    add	r0, #1
    strb	r0, [r7, #0]
    b	.L_loop_2
    .ltorg
.L_skip_10:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_loop_2
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
