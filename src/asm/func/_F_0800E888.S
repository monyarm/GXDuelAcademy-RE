.file "_F_0800E888.S"
.thumb
F_0800E888:
    push	{lr}
    add	r2, r1, #0
    movs	r1, #0
    bl	F_0800E6A0
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    cmp	r2, #255
    beq	.L_skip
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #31
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
