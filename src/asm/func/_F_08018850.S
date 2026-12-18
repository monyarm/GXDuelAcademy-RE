.file "_F_08018850.S"
.thumb
F_08018850:
    push	{r4, r5, lr}
    add	r5, r0, #0
    bl	F_08015C78
    cmp	r0, #0
    beq	.L_skip
    ldr	r4, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r5, #0
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    movs	r0, #60
    cmp	r3, #0
    beq	.L_skip_2
    ldr	r0, =0x0000803C
.L_skip_2:
    lsl	r1, r5, #16
    lsr	r1, r1, #16
    movs	r2, #14
    bl	DrawDialogueNumber
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
