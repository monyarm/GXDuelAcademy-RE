.file "_F_08030280.S"
.thumb
F_08030280:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #16
    add	r6, r0, #0
    add	r4, r2, #0
    ldr	r7, =PlayerDuelData
    movs	r3, #127
    add	r0, r1, #0
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r2, r2, r0
    add	r2, r2, r7
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #15
    bne	.L_skip
    movs	r1, #255
    add	r0, sp, #12
    strb	r1, [r0, #0]
    ldr	r0, =0x0000132C
    add	r1, #7
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    add	r1, sp, #12
    str	r1, [sp, #8]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	F_08010A30
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r4, r4, r1
.L_skip:
    add	r0, r6, #0
    mul	r0, r5
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    cmp	r0, r4
    bcc	.L_skip_2
    movs	r0, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_3:
    add	sp, #16
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
