.file "_F_08011A88.S"
.thumb
F_08011A88:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    movs	r0, #0
    mov	ip, r0
    movs	r7, #0
    ldr	r4, =PlayerDuelData
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    add	r3, r6, #0
    mul	r3, r5
    add	r0, r3, r4
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    mov	r9, r4
    cmp	ip, r1
    bge	.L_skip
    ldr	r0, =card_stats
    mov	r8, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r0, r4, r1
    add	r3, r3, r0
.L_loop:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_2
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r4
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, r8
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_2
    movs	r0, #1
    add	ip, r0
.L_skip_2:
    add	r3, #1
    add	r7, #1
    mov	r4, r9
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    add	r0, r6, #0
    mul	r0, r5
    add	r0, r0, r4
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r7, r1
    blt	.L_loop
.L_skip:
    mov	r0, ip
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
