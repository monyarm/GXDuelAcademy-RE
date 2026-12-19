.file "_F_0800B7FC.S"
.thumb
F_0800B7FC:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    ldr	r4, =CardListData
    movs	r2, #0
    ldr	r0, =CardListHalf_unk_70BE_0
    add	r1, r4, r0
    ldrh	r3, [r1, #0]
    cmp	r2, r3
    bge	.L_return
    add	r7, r0, #0
    add	r3, r4, #0
    add	r6, r1, #0
.L_loop_2:
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    cmp	r0, r5
    bne	.L_skip
    ldrh	r0, [r1, #0]
    sub	r0, #1
    strh	r0, [r1, #0]
    cmp	r2, r0
    bge	.L_return
    add	r3, r4, r7
    lsl	r0, r2, #2
    add	r1, r0, r4
.L_loop:
    ldr	r0, [r1, #4]
    stmia	r1!, {r0}
    add	r2, #1
    ldrh	r0, [r3, #0]
    cmp	r2, r0
    blt	.L_loop
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r3, #4
    add	r2, #1
    ldrh	r0, [r6, #0]
    cmp	r2, r0
    blt	.L_loop_2
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
