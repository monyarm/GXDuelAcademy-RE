.file "_F_08041690.S"
.thumb
F_08041690:
    push	{r4, r5, r6, r7, lr}
    ldr	r7, =PlayerDuelData
    ldrh	r1, [r0, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r4, #127
    add	r1, r4, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r6, #128
    add	r1, r6, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r7
    add	r2, #60
    ldrb	r2, [r2, #0]
    movs	r1, #8
    ldrb	r0, [r0, #2]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip
    cmp	r2, #255
    beq	.L_skip
    add	r0, r2, #0
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r2, r6
    lsl	r0, r2, #16
    lsr	r0, r0, #23
    mul	r0, r3
    add	r5, r1, r0
    add	r2, r5, r7
    ldr	r0, [r2, #48]
    lsl	r3, r0, #12
    lsr	r1, r3, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    lsr	r1, r3, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r4, #1
    sub	r4, r4, r0
    add	r0, r7, #0
    add	r0, #40
    add	r0, r5, r0
    ldr	r0, [r0, #0]
    bl	F_080E22EC
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_0801AD6C
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
