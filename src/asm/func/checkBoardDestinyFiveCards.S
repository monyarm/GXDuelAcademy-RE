.file "checkBoardDestinyFiveCards.S"
.thumb
CheckBoardDestinyFiveCards:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    movs	r4, #0
    movs	r5, #5
    ldr	r6, =PlayerDuelData
.L_loop:
    movs	r0, #11
    mul	r0, r7
    add	r0, r5, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    bne	.L_skip
    b	.L_case_2
.L_skip:
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_2
    b	.L_case_2
.L_skip_2:
    ldr	r3, =card_number_to_id
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r6
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    ldr	r1, =0xFFFFEB98
    add	r0, r0, r1
    cmp	r0, #50
    bls	.L_skip_3
    b	.L_case_2
.L_skip_3:
    lsl	r0, r0, #2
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
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    movs	r0, #1
    b	.L_skip_4
.L_case_3:
    movs	r0, #2
    b	.L_skip_4
.L_case_4:
    movs	r0, #4
    b	.L_skip_4
.L_case_5:
    movs	r0, #8
    b	.L_skip_4
.L_case_6:
    movs	r0, #16
.L_skip_4:
    orr	r4, r0
.L_case_2:
    add	r5, #1
    cmp	r5, #9
    bgt	.L_skip_5
    b	.L_loop
.L_skip_5:
    cmp	r4, #31
    beq	.L_skip_6
    movs	r0, #0
    b	.L_return
.L_skip_6:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
