.file "_F_0801100C.S"
.thumb
F_0801100C:
    push	{r4, r5, r6, lr}
    movs	r4, #0
    ldr	r5, =PlayerDuelData
    movs	r1, #11
    add	r6, r0, #0
    mul	r6, r1
.L_loop:
    add	r0, r4, r6
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCDC0
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
