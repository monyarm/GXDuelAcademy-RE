.file "_F_08061E2C.S"
.thumb
F_08061E2C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #8
    add	r7, r0, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x0000562C
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r0, r1
    ldr	r2, =0x00002AA6
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    bge	.L_skip_2
    sub	r2, #1
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip
.L_skip_2:
    ldr	r0, =0x000016D4
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_3
    movs	r6, #0
    movs	r5, #0
    ldr	r3, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r2, r7, #0
    mul	r2, r4
    add	r0, r2, r3
    ldr	r0, [r0, #28]
    lsl	r1, r0, #12
    lsr	r0, r1, #25
    cmp	r6, r0
    bge	.L_skip_4
    add	r7, r3, #0
    mov	r8, r4
    ldr	r0, =card_stats
    mov	ip, r0
    add	r4, r1, #0
    ldr	r1, =0x00002924
    add	r0, r7, r1
    add	r3, r2, r0
.L_loop:
    ldrb	r2, [r3, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    mov	r1, r8
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, ip
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_5
    movs	r6, #1
.L_skip_5:
    add	r3, #1
    add	r5, #1
    lsr	r0, r4, #25
    cmp	r5, r0
    bge	.L_skip_4
    cmp	r6, #0
    beq	.L_loop
.L_skip_4:
    cmp	r6, #0
    bne	.L_skip_3
.L_skip:
    movs	r0, #0
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #1
.L_skip_6:
    add	sp, #8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
