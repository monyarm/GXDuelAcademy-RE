.file "_F_0806FE4C.S"
.thumb
F_0806FE4C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    mov	r8, r0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    bl	F_0806FD38
    mov	r9, r0
    movs	r4, #1
    neg	r4, r4
    cmp	r9, r4
    beq	.L_skip
    mov	r0, r8
    movs	r1, #0
    bl	F_08011074
    cmp	r0, r4
    beq	.L_skip
    mov	r0, r8
    bl	F_0802D1C0
    cmp	r0, #0
    bne	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_skip_3
.L_skip_2:
    movs	r7, #0
    ldr	r0, =ai_special_bank
    mov	r2, r9
    lsl	r1, r2, #3
    add	r0, r1, r0
    str	r1, [sp, #16]
    ldrb	r0, [r0, #4]
    cmp	r7, r0
    bge	.L_skip_4
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	sl, r3
    mov	r0, r8
    mul	r0, r3
    ldr	r1, =PlayerDuelData
    add	r0, r0, r1
    str	r0, [sp, #12]
.L_loop_3:
    movs	r6, #1
    neg	r6, r6
    movs	r5, #0
    ldr	r1, =PlayerDuelData
    mov	r2, sl
    ldr	r3, [sp, #12]
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_skip_5
.L_loop_2:
    mov	r0, r8
    mul	r0, r2
    add	r0, r5, r0
    ldr	r2, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r1, r2
    add	r4, r0, r1
    ldrb	r2, [r4, #0]
    mov	r0, r9
    add	r1, r7, #0
    bl	F_0806FDD0
    lsl	r0, r0, #16
    add	r3, r5, #1
    cmp	r0, #0
    beq	.L_skip_6
    ldrb	r6, [r4, #0]
    cmp	r7, #0
    ble	.L_skip_6
    mov	r1, sp
    add	r2, r7, #0
.L_loop:
    ldr	r0, [r1, #0]
    cmp	r0, r6
    bne	.L_skip_7
    movs	r6, #1
    neg	r6, r6
.L_skip_7:
    add	r1, #4
    sub	r2, #1
    cmp	r2, #0
    bne	.L_loop
.L_skip_6:
    add	r5, r3, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r2
    add	r0, r0, r1
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_skip_5
    movs	r0, #1
    neg	r0, r0
    cmp	r6, r0
    beq	.L_loop_2
.L_skip_5:
    movs	r0, #1
    neg	r0, r0
    cmp	r6, r0
    beq	.L_skip
    lsl	r0, r7, #2
    add	r0, sp
    str	r6, [r0, #0]
    add	r7, #1
    ldr	r0, =ai_special_bank
    ldr	r3, [sp, #16]
    add	r0, r3, r0
    ldrb	r0, [r0, #4]
    cmp	r7, r0
    blt	.L_loop_3
.L_skip_4:
    movs	r0, #1
.L_skip_3:
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
