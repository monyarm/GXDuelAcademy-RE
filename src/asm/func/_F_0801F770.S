.file "_F_0801F770.S"
.thumb
F_0801F770:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    movs	r5, #0
    ldr	r6, =PlayerDuelData
.L_loop:
    movs	r0, #11
    mul	r0, r7
    add	r0, r5, r0
    ldr	r2, =TargetSelect - PlayerDuelData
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
    movs	r1, #1
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    add	r0, r4, #0
    movs	r1, #2
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    add	r0, r4, #0
    movs	r1, #6
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
