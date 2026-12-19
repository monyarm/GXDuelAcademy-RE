.file "_F_0807685C.S"
.thumb
F_0807685C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    mov	r9, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #0]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	sl, r2
    movs	r0, #0
    str	r0, [sp, #4]
    movs	r1, #255
    str	r1, [sp, #8]
    movs	r2, #0
    str	r2, [sp, #12]
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r9
    mul	r1, r3
    add	r1, r1, r4
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    ldr	r1, [sp, #4]
    cmp	r1, r0
    blt	.L_skip
    b	.L_skip_2
.L_skip:
    mov	r0, r9
    mul	r0, r3
    ldr	r2, [sp, #12]
    add	r0, r2, r0
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r5, #7
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r0, r4
    ldrh	r2, [r0, #36]
    lsl	r1, r2, #17
    lsr	r6, r1, #17
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r4, r0, #28
    movs	r0, #0
    mov	r8, r0
    movs	r0, #1
    add	r1, r5, #0
    bl	F_0806E7A8
    movs	r1, #6
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    add	r0, r6, #0
    bl	F_080DD328
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    cmp	r4, #6
    bhi	.L_skip_7
    lsl	r0, r4, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_3
.L_case_2:
    movs	r0, #1
    b	.L_skip_8
.L_case_3:
    movs	r0, #2
    b	.L_skip_8
.L_skip_7:
    movs	r0, #3
.L_skip_8:
    mov	r1, sl
    and	r0, r1
    cmp	r0, #0
    beq	.L_case
    movs	r2, #1
    mov	r8, r2
.L_case:
    mov	r0, r9
    add	r1, r5, #0
    bl	F_0806E7A8
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #0
    mov	r8, r0
.L_skip_9:
    ldr	r6, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r0, r5, #7
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r4, r1, r0
    add	r0, r4, r6
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    bl	F_080DCED4
    cmp	r0, #0
    beq	.L_skip_10
    movs	r0, #1
    mov	r1, r9
    sub	r0, r0, r1
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r1, r6
    add	r0, r6, #0
    add	r0, #40
    add	r0, r4, r0
    ldr	r1, [r1, #0]
    ldr	r0, [r0, #0]
    cmp	r1, r0
    bls	.L_skip_10
    ldr	r2, [sp, #0]
    cmp	r2, #0
    bne	.L_skip_10
    movs	r0, #0
    mov	r8, r0
.L_skip_10:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_EXODIA_THE_FORBIDDEN_ONE
    cmp	r1, r0
    bgt	.L_skip_11
    sub	r0, #4
    cmp	r1, r0
    blt	.L_skip_11
    movs	r1, #0
    mov	r8, r1
.L_skip_11:
    mov	r2, r8
    cmp	r2, #0
    beq	.L_skip_4
    ldr	r0, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r3, #44
    b	.L_skip_13
    .ltorg
.L_skip_12:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r3, #40
.L_skip_13:
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    ldr	r2, [sp, #4]
    cmp	r2, r1
    bge	.L_skip_4
    str	r1, [sp, #4]
    str	r5, [sp, #8]
.L_skip_4:
    ldr	r0, [sp, #12]
    add	r0, #1
    str	r0, [sp, #12]
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r9
    mul	r0, r3
    add	r0, r0, r4
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    ldr	r2, [sp, #12]
    cmp	r2, r1
    bge	.L_skip_2
    b	.L_skip
.L_skip_2:
    ldr	r0, [sp, #8]
    cmp	r0, #255
    bne	.L_skip_14
    movs	r0, #255
    b	.L_skip_15
    .ltorg
.L_skip_14:
    ldr	r1, [sp, #4]
    lsl	r0, r1, #16
    ldr	r2, [sp, #8]
    orr	r0, r2
.L_skip_15:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
