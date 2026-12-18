.file "_F_0805A13C.S"
.thumb
F_0805A13C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r5, r0, #0
    mov	r8, r2
    add	r6, r3, #0
    ldr	r0, [sp, #36]
    ldr	r2, [sp, #40]
    lsl	r1, r1, #24
    lsr	r7, r1, #24
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #0]
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    movs	r4, #127
    and	r4, r7
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_08059E90
    sub	r4, #100
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    cmp	r4, #26
    bls	.L_case_5
    cmp	r0, #0
    blt	.L_case_5
    add	r0, r5, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip
    movs	r4, #0
    movs	r3, #0
    cmp	r4, r6
    bge	.L_skip_2
    mov	ip, r9
    movs	r5, #127
.L_loop:
    mov	r1, r8
    add	r0, r1, r3
    ldrb	r1, [r0, #0]
    add	r0, r5, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, ip
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    movs	r4, #1
.L_skip_3:
    add	r3, #1
    cmp	r3, r6
    bge	.L_skip_2
    cmp	r4, #0
    beq	.L_loop
.L_skip_2:
    cmp	r4, #0
    bne	.L_skip
    movs	r0, #4
    b	.L_skip_4
    .ltorg
.L_skip:
    add	r0, r7, #0
    mov	r1, r8
    add	r2, r6, #0
    mov	r3, sl
    bl	F_0805A028
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #5
    bhi	.L_case
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case
    .word .L_case_5
.L_case_5:
    movs	r0, #5
    b	.L_skip_4
.L_case_2:
    movs	r0, #1
    b	.L_skip_4
.L_case_4:
    movs	r0, #3
    b	.L_skip_4
.L_case_3:
    ldr	r0, [sp, #0]
    cmp	r0, #0
    beq	.L_case
    movs	r0, #2
    b	.L_skip_4
.L_case:
    movs	r0, #0
.L_skip_4:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
