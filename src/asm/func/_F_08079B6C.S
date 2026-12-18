.file "_F_08079B6C.S"
.thumb
F_08079B6C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r1, #0
    movs	r5, #128
    add	r1, r0, #0
    and	r1, r5
    asr	r1, r1, #7
    mov	ip, r1
    movs	r3, #127
    add	r6, r0, #0
    and	r6, r3
    ldr	r1, =PlayerDuelData
    mov	r8, r1
    lsl	r1, r6, #2
    add	r1, r1, r6
    lsl	r1, r1, #4
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r4, ip
    mul	r4, r2
    add	r2, r4, #0
    add	r1, r1, r2
    mov	r2, r8
    add	r4, r1, r2
    ldr	r2, [r4, #48]
    lsl	r2, r2, #12
    lsr	r2, r2, #24
    add	r1, r2, #0
    and	r1, r5
    asr	r5, r1, #7
    and	r3, r2
    ldrh	r2, [r4, #36]
    lsl	r1, r2, #17
    lsr	r2, r1, #17
    cmp	r0, #0
    bge	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r3, #5
    beq	.L_skip_3
    cmp	r3, #5
    bgt	.L_skip_4
    cmp	r3, #0
    beq	.L_skip_5
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r3, #10
    beq	.L_skip_3
    cmp	r3, #15
    beq	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    lsl	r1, r5, #4
    movs	r0, #1
    lsl	r0, r1
.L_loop:
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_2
.L_skip_5:
    lsl	r1, r5, #4
    movs	r0, #240
    lsl	r0, r1
    and	r0, r7
    add	r3, r1, #0
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    movs	r5, #0
    movs	r2, #0
    movs	r0, #32
    lsl	r0, r3
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_10
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r5, r0, #31
.L_skip_10:
    movs	r0, #16
    lsl	r0, r3
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_11
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_11
    movs	r5, #1
.L_skip_11:
    movs	r0, #128
    lsl	r0, r3
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_12
    lsl	r0, r6, #2
    add	r0, r0, r6
    lsl	r0, r0, #4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r4, ip
    mul	r4, r1
    add	r1, r4, #0
    add	r0, r0, r1
    add	r0, r8
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_12
    movs	r2, #1
.L_skip_12:
    movs	r0, #64
    lsl	r0, r3
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_13
    lsl	r0, r6, #2
    add	r0, r0, r6
    lsl	r0, r0, #4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r3, ip
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r8
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip_13
    movs	r2, #1
.L_skip_13:
    cmp	r2, #0
    beq	.L_skip_2
    cmp	r5, #0
    bne	.L_skip_8
    b	.L_skip_2
    .ltorg
.L_skip_3:
    lsl	r3, r5, #4
    movs	r5, #14
    lsl	r5, r3
    and	r5, r7
    cmp	r5, #0
    beq	.L_skip_2
    lsl	r0, r6, #2
    add	r0, r0, r6
    lsl	r0, r0, #4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r4, ip
    mul	r4, r1
    add	r1, r4, #0
    add	r0, r0, r1
    add	r0, r8
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_14
    movs	r0, #2
    lsl	r0, r3
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    movs	r0, #2
    lsl	r0, r3
    cmp	r5, r0
    beq	.L_skip_2
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_15
    cmp	r0, #22
    bne	.L_skip_16
    movs	r0, #4
    lsl	r0, r3
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    movs	r0, #8
    lsl	r0, r3
    b	.L_loop
.L_skip_16:
    movs	r0, #4
    lsl	r0, r3
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_2
.L_skip_8:
    movs	r0, #1
    b	.L_return
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
