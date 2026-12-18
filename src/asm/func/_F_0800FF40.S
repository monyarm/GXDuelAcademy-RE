.file "_F_0800FF40.S"
.thumb
F_0800FF40:
    push	{r4, r5, lr}
    ldr	r5, =PlayerDuelData
    movs	r4, #127
    add	r1, r0, #0
    and	r1, r4
    lsl	r3, r1, #2
    add	r3, r3, r1
    lsl	r3, r3, #4
    movs	r1, #128
    and	r0, r1
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r3, r3, r0
    add	r3, r3, r5
    ldr	r0, [r3, #48]
    lsl	r0, r0, #12
    lsr	r2, r0, #24
    and	r1, r2
    lsl	r1, r1, #16
    lsr	r5, r1, #23
    add	r0, r2, #0
    add	r2, r4, #0
    and	r2, r0
    ldrh	r3, [r3, #50]
    lsl	r0, r3, #20
    lsr	r0, r0, #24
    add	r1, r4, #0
    and	r1, r0
    cmp	r2, #11
    beq	.L_skip
    cmp	r2, #12
    bne	.L_skip_2
    add	r0, r5, #0
    bl	F_0800FD80
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, r5, #0
    bl	F_0800FE60
.L_skip_3:
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    b	.L_return
.L_skip_2:
    movs	r0, #255
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
