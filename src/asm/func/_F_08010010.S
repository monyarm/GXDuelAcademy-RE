.file "_F_08010010.S"
.thumb
F_08010010:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r3, r1, #0
    add	r5, r2, #0
    cmp	r3, #0
    blt	.L_skip
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r4, #0
    mul	r1, r0
    add	r0, r1, r2
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r3, r0
    bge	.L_skip
    add	r0, r3, r1
    ldr	r6, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r2, r6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    strb	r0, [r5, #0]
    add	r0, r4, #0
    add	r1, r3, #0
    bl	F_0800FD80
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
