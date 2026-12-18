.file "_F_0801F484.S"
.thumb
F_0801F484:
    push	{lr}
    bl	F_0801F400
    ldr	r1, =PlayerDuelData
    ldr	r2, [r1, #0]
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    add	r2, r2, r0
    sub	r1, r1, r0
    ldr	r0, =0x00000A69
    cmp	r2, r0
    bgt	.L_skip
    movs	r0, #2
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r1, r0
    ble	.L_skip_2
    movs	r0, #0
    b	.L_return
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
