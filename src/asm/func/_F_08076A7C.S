.file "_F_08076A7C.S"
.thumb
F_08076A7C:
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
    str	r2, [sp, #4]
    ldr	r0, =0x0001869F
    str	r0, [sp, #8]
    movs	r1, #255
    str	r1, [sp, #12]
    movs	r2, #0
    mov	sl, r2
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
    cmp	sl, r0
    blt	.L_skip
    b	.L_skip_2
.L_skip:
    mov	r0, r9
    mul	r0, r3
    add	r0, sl
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #255
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r2, #127
    add	r0, r6, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r0, r6, #7
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsr	r7, r0, #7
    add	r4, r2, #0
    and	r4, r0
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r5, r0, #28
    movs	r0, #0
    mov	r8, r0
    movs	r0, #1
    add	r1, r6, #0
    bl	F_0806E7A8
    movs	r1, #6
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    cmp	r4, #15
    bne	.L_skip_4
    cmp	r7, r9
    bne	.L_skip_4
    cmp	r5, #6
    bhi	.L_skip_6
    lsl	r0, r5, #2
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
    b	.L_skip_7
.L_case_3:
    movs	r0, #2
    b	.L_skip_7
.L_skip_6:
    movs	r0, #3
.L_skip_7:
    ldr	r1, [sp, #4]
    and	r0, r1
    cmp	r0, #0
    beq	.L_case
    movs	r2, #1
    mov	r8, r2
.L_case:
    mov	r0, r9
    add	r1, r6, #0
    bl	F_0806E7A8
    cmp	r0, #0
    bne	.L_skip_8
    movs	r0, #0
    mov	r8, r0
.L_skip_8:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #7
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
    bgt	.L_skip_9
    sub	r0, #4
    cmp	r1, r0
    blt	.L_skip_9
    movs	r1, #0
    mov	r8, r1
.L_skip_9:
    mov	r2, r8
    cmp	r2, #0
    beq	.L_skip_4
    ldr	r0, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r3, #44
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r3, #40
.L_skip_11:
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    ldr	r2, [sp, #8]
    cmp	r2, r1
    ble	.L_skip_4
    str	r1, [sp, #8]
    str	r6, [sp, #12]
.L_skip_4:
    movs	r0, #1
    add	sl, r0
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
    cmp	sl, r1
    bge	.L_skip_2
    b	.L_skip
.L_skip_2:
    ldr	r2, [sp, #12]
    cmp	r2, #255
    bne	.L_skip_12
    movs	r0, #255
    b	.L_skip_13
    .ltorg
.L_skip_12:
    ldr	r1, [sp, #8]
    lsl	r0, r1, #16
    ldr	r2, [sp, #12]
    orr	r0, r2
.L_skip_13:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
