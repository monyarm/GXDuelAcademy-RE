.file "_F_0800EC14.S"
.thumb
F_0800EC14:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r2, r1, #0
    add	r2, #60
    ldrb	r0, [r2, #0]
    add	r5, r0, #0
    add	r1, #61
    movs	r0, #15
    ldrb	r4, [r1, #0]
    and	r4, r0
    movs	r0, #255
    strb	r0, [r2, #0]
    movs	r0, #0
    strb	r0, [r1, #0]
    movs	r6, #0
    mov	ip, r3
    b	.L_skip
    .ltorg
.L_loop_2:
    lsl	r2, r6, #1
    add	r2, r2, r3
    add	r2, r2, r1
    mov	r0, ip
    add	r0, #64
    add	r2, r2, r0
    lsl	r0, r7, #24
    lsr	r0, r0, #24
    lsl	r1, r4, #8
    orr	r0, r1
    ldrh	r2, [r2, #0]
    cmp	r2, r0
    bne	.L_case_2
    sub	r0, r4, #1
    cmp	r0, #14
    bhi	.L_case_2
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case
    .word .L_case
.L_case:
    movs	r0, #127
    and	r0, r5
    lsl	r4, r0, #2
    add	r4, r4, r0
    lsl	r4, r4, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r5, r0, #0
    mul	r5, r1
    add	r3, r4, r5
    add	r3, ip
    add	r3, #62
    ldrb	r2, [r3, #0]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #0]
    lsl	r2, r6, #1
    add	r0, r2, #2
    add	r7, r0, r4
    add	r4, r2, r4
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    cmp	r6, r1
    bge	.L_return
.L_loop:
    add	r2, r4, r5
    mov	r1, ip
    add	r1, #64
    add	r2, r2, r1
    add	r0, r7, r5
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    strh	r0, [r2, #0]
    add	r7, #2
    add	r4, #2
    add	r6, #1
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r6, r0
    blt	.L_loop
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    add	r6, #1
.L_skip:
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r3, r0, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r0, r3, r1
    add	r0, ip
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r6, r0
    bge	.L_return
    b	.L_loop_2
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
