.file "_F_08097884.S"
.thumb
F_08097884:
    push	{r4, r5, r6, lr}
    bl	F_08008CF4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #127
    add	r5, r0, #0
    and	r5, r1
    movs	r2, #128
    add	r1, r0, #0
    and	r1, r2
    lsl	r1, r1, #24
    lsr	r6, r1, #31
    bl	F_08008C6C
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    ldr	r2, =DuelFieldState
    movs	r0, #1
    ldrb	r1, [r2, #24]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #2
    ldrh	r1, [r2, #4]
    orr	r0, r1
    strh	r0, [r2, #4]
.L_skip:
    ldrh	r1, [r2, #4]
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r4, [r2, #20]
    movs	r6, #0
    movs	r5, #0
.L_skip_2:
    movs	r0, #132
    lsl	r0, r0, #8
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #128
    lsl	r0, r0, #3
    and	r0, r1
    cmp	r0, #0
    beq	.L_case_2
.L_loop:
    bl	F_08096E18
    b	.L_case_2
    .ltorg
.L_skip_3:
    cmp	r5, #15
    bhi	.L_case_2
    lsl	r0, r5, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_4
.L_case_4:
    cmp	r4, #255
    beq	.L_loop
    cmp	r6, #0
    beq	.L_skip_4
    cmp	r6, #1
    bne	.L_loop
    movs	r0, #1
    bl	F_08011300
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_loop
.L_case_3:
    add	r0, r6, #0
    add	r1, r5, #0
    bl	F_08097558
    b	.L_case_2
.L_case:
    cmp	r4, #255
    beq	.L_loop
    cmp	r6, #0
    beq	.L_skip_4
    cmp	r6, #1
    bne	.L_skip_5
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_5
.L_skip_4:
    add	r0, r4, #0
    bl	F_08097100
    b	.L_case_2
    .ltorg
.L_skip_5:
    bl	F_08096E18
.L_case_2:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
