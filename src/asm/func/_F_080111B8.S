.file "_F_080111B8.S"
.thumb
F_080111B8:
    push	{r4, r5, r6, lr}
    movs	r5, #0
    ldr	r6, =PlayerDuelData
.L_loop:
    movs	r0, #11
    mul	r0, r5
    ldr	r2, =UnkRam_0202786A - PlayerDuelData
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r6
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    add	r0, r4, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    b	.L_return
    .ltorg
.L_skip:
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop
    movs	r0, #255
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
