.file "canTargetSystemDown.S"
.thumb
CanTargetSystemDown:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    cmp	r5, #255
    beq	.L_skip
    ldr	r4, =PlayerDuelData
    movs	r7, #127
    add	r0, r5, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r5, #0
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r2, r0, #12
    lsr	r0, r2, #24
    and	r3, r0
    lsl	r3, r3, #16
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    beq	.L_skip
    lsr	r0, r2, #24
    add	r2, r7, #0
    and	r2, r0
    cmp	r2, #0
    beq	.L_skip_2
    cmp	r2, #13
    beq	.L_skip_3
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
.L_skip_3:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #7
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
