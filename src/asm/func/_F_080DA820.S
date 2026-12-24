.file "_F_080DA820.S"
.thumb
F_080DA820:
    push	{r4, r5, lr}
    ldr	r0, =VRAM + 0xF800
    movs	r1, #128
    lsl	r1, r1, #4
    bl	CallsFastClearMemory
    ldr	r1, =EndingScreen
    ldrb	r2, [r1, #10]
    lsl	r0, r2, #1
    add	r0, r0, r2
    ldrb	r1, [r1, #11]
    sub	r1, r0, r1
    movs	r0, #20
    sub	r0, r0, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r1, r0, #1
    movs	r5, #0
    cmp	r5, r2
    bge	.L_return
    add	r4, r1, #0
.L_loop:
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #0
    bl	DrawEndingTextRow
    add	r4, #3
    add	r5, #1
    ldr	r0, =EndingScreen
    ldrb	r0, [r0, #10]
    cmp	r5, r0
    blt	.L_loop
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
