.file "_F_08006210.S"
.thumb
    push	{r4, lr}
    ldr	r4, =DuelFieldState
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    bl	F_0800A498
    bl	F_0809A588
    bl	F_08097884
    movs	r0, #65
    ldrh	r4, [r4, #4]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip
    bl	F_0809937C
    bl	F_08091F14
.L_skip:
    bl	F_0809970C
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
