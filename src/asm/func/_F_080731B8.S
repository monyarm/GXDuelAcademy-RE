.file "_F_080731B8.S"
.thumb
F_080731B8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    str	r0, [sp, #0]
    str	r1, [sp, #4]
    mov	r8, r2
    mov	r9, r3
    movs	r7, #0
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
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
    mov	sl, r3
    add	r3, r4, #0
    add	r5, r2, #0
.L_loop:
    mov	r0, r8
    mul	r0, r3
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, sl
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mul	r1, r3
    add	r0, r0, r1
    add	r0, sl
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_2
    mov	r0, r8
    add	r1, r4, #0
    str	r3, [sp, #8]
    bl	F_08031070
    ldr	r3, [sp, #8]
    cmp	r0, #0
    beq	.L_skip_2
    mov	r2, r9
    add	r0, r2, r7
    strb	r4, [r0, #0]
    add	r7, #1
.L_skip_2:
    add	r6, #1
    ldrb	r0, [r5, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r5, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
.L_skip:
    movs	r6, #0
    ldr	r5, =PlayerDuelData
    mov	sl, r5
    mov	r0, r9
    add	r5, r7, r0
.L_loop_2:
    movs	r0, #11
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r6, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, sl
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_3
    movs	r3, #127
    add	r1, r4, #0
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, sl
    ldr	r0, [r0, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r3, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_4
    cmp	r1, #5
    bgt	.L_skip_5
    cmp	r1, #0
    beq	.L_skip_6
    b	.L_skip_3
    .ltorg
.L_skip_5:
    cmp	r1, #10
    beq	.L_skip_4
    b	.L_skip_3
.L_skip_6:
    mov	r0, r8
    add	r1, r4, #0
    bl	F_08031070
    b	.L_skip_7
.L_skip_4:
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_skip_3
    ldr	r0, [sp, #0]
    ldr	r1, [sp, #4]
    mov	r2, r8
    add	r3, r4, #0
    bl	F_0803146C
.L_skip_7:
    cmp	r0, #0
    beq	.L_skip_3
    strb	r4, [r5, #0]
    add	r5, #1
    add	r7, #1
.L_skip_3:
    add	r6, #1
    cmp	r6, #10
    ble	.L_loop_2
    movs	r6, #0
    cmp	r6, r7
    bge	.L_skip_8
    ldr	r2, =card_number_to_id
    mov	sl, r2
    ldr	r4, =PlayerDuelData
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r5
    add	r5, r4, r5
.L_loop_4:
    movs	r3, #0
    mov	r1, r9
    add	r0, r1, r6
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_PREMATURE_BURIAL
    cmp	r1, r0
    beq	.L_skip_9
    ldr	r0, =CARD_AUTONOMOUS_ACTION_UNIT
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_11
    .ltorg
.L_skip_9:
    movs	r3, #200
    lsl	r3, r3, #2
    b	.L_skip_11
.L_skip_10:
    ldr	r3, =0x000005DC
.L_skip_11:
    add	r1, r3, #0
    add	r1, #200
    ldr	r0, [r5, #0]
    cmp	r0, r1
    bcs	.L_skip_12
    sub	r7, #1
    add	r2, r6, #0
    cmp	r6, r7
    bge	.L_skip_8
.L_loop_3:
    mov	r1, r9
    add	r0, r1, r2
    ldrb	r1, [r0, #1]
    strb	r1, [r0, #0]
    add	r2, #1
    cmp	r2, r7
    blt	.L_loop_3
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    add	r6, #1
.L_skip_13:
    cmp	r6, r7
    blt	.L_loop_4
.L_skip_8:
    add	r0, r7, #0
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
