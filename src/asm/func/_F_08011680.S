.file "_F_08011680.S"
.thumb
F_08011680:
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
    add	r1, r6, #0
    mul	r1, r5
    add	r0, r1, r4
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    mov	r9, r4
    cmp	ip, r0
    bge	.L_skip
    ldr	r2, =card_stats
    mov	r8, r2
    ldr	r2, =UnkRam_02024B74 - PlayerDuelData
    add	r0, r4, r2
    add	r3, r1, r0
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
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r7, r0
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
