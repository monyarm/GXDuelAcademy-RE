.file "_F_080320EC.S"
.thumb
F_080320EC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    add	r6, r0, #0
    bl	ConditionOnSummon
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_loop:
    movs	r0, #1
    b	.L_skip_3
.L_skip:
    ldr	r0, =0x0000128B
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    ble	.L_skip_2
    movs	r4, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r9, r1
    mov	r1, r9
    mul	r1, r0
    add	r1, r8
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    bge	.L_skip_2
    mov	sl, r8
    mov	r5, r9
    ldr	r7, =UnkRam_02024A74 - PlayerDuelData
    add	r7, r8
.L_loop_2:
    lsl	r3, r3, #31
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r4, r1
    add	r1, r1, r7
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r3, r3, #31
    add	r1, r3, #0
    mul	r1, r5
    add	r1, r4, r1
    add	r1, r1, r7
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r2, r2, r0
    add	r2, sl
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r2, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #1
    bne	.L_skip_4
    add	r0, r2, #0
    bl	F_080DCDC0
    cmp	r0, #0
    beq	.L_loop
.L_skip_4:
    add	r4, #1
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r1, r9
    mul	r1, r0
    add	r1, r8
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_2:
    movs	r0, #0
.L_skip_3:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
