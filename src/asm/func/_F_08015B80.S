.file "_F_08015B80.S"
.thumb
F_08015B80:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    ldr	r6, =PlayerDuelData
    movs	r2, #127
    and	r2, r0
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r3, r1, #4
    movs	r1, #128
    and	r1, r0
    asr	r1, r1, #7
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    add	r2, r1, #0
    mul	r2, r7
    add	r0, r3, r2
    add	r0, r0, r6
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r4, #0
    mov	sl, r6
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #127
    mov	ip, r0
    str	r3, [sp, #0]
    movs	r5, #128
    mov	r9, r5
    mov	r8, r1
    add	r0, r6, #0
    add	r0, #64
    add	r0, r2, r0
    add	r3, r3, r0
.L_loop:
    ldrh	r0, [r3, #0]
    lsr	r1, r0, #8
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    cmp	r1, #6
    bne	.L_skip_2
    add	r0, r2, #0
    mov	r1, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r2, #0
    mov	r5, r9
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, ip
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_2
    add	r0, r2, #0
    b	.L_skip_3
    .ltorg
.L_skip_2:
    add	r3, #2
    add	r4, #1
    mov	r6, sl
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r7
    ldr	r1, [sp, #0]
    add	r0, r1, r0
    add	r0, r0, r6
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    movs	r0, #255
.L_skip_3:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
