.file "_F_080B6C14.S"
.thumb
F_080B6C14:
    push	{r4, r5, r6, lr}
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_18E8_0
    add	r6, r0, r1
    ldrh	r5, [r6, #0]
    add	r5, #12
    sub	r1, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    blt	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, r5, #0
    movs	r1, #14
    bl	__modsi3
    add	r4, r0, #0
    lsl	r4, r4, #9
    ldr	r0, =OBJ_VRAM + 0x2C00
    add	r4, r4, r0
    lsl	r1, r5, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #1
    bl	F_080B64E8
    ldrh	r0, [r6, #0]
    add	r0, #1
    strh	r0, [r6, #0]
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
