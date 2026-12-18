.file "_F_0800ED68.S"
.thumb
F_0800ED68:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    bl	F_0800EAC4
    ldr	r4, =PlayerDuelData
    movs	r1, #127
    mov	r0, r8
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r2, r0, #4
    movs	r0, #128
    mov	r1, r8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r0, r2, r1
    add	r0, r0, r4
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r3, #0
    mov	ip, r3
    mov	r9, r4
    cmp	r0, #0
    bne	.L_skip
    b	.L_return
.L_skip:
    movs	r3, #0
    mov	r5, ip
    lsl	r0, r5, #1
    add	r0, r0, r2
    add	r0, r0, r1
    add	r1, r4, #0
    add	r1, #64
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #15
    and	r0, r1
    sub	r0, #1
    cmp	r0, #14
    bhi	.L_case_2
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case
    .word .L_case
.L_case:
    movs	r3, #1
.L_case_2:
    cmp	r3, #0
    beq	.L_skip_2
    movs	r0, #127
    mov	r1, r8
    and	r0, r1
    lsl	r4, r0, #2
    add	r4, r4, r0
    lsl	r4, r4, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r5, r0, #0
    mul	r5, r1
    add	r3, r4, r5
    add	r3, r9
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
    mov	r6, ip
    lsl	r2, r6, #1
    add	r0, r2, #2
    add	r7, r0, r4
    add	r4, r2, r4
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    cmp	ip, r1
    bge	.L_skip_3
.L_loop:
    add	r2, r4, r5
    mov	r1, r9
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
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r3, #1
    add	ip, r3
.L_skip_3:
    ldr	r4, =PlayerDuelData
    movs	r1, #127
    mov	r5, r8
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r2, r0, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r0, r2, r1
    add	r0, r0, r4
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    mov	r9, r4
    cmp	ip, r0
    bge	.L_return
    b	.L_skip
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
