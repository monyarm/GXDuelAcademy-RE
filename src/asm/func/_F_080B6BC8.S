.file "_F_080B6BC8.S"
.thumb
F_080B6BC8:
    push	{r4, r5, lr}
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_18E8_0
    add	r1, r0, r2
    ldrh	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    sub	r0, #1
    strh	r0, [r1, #0]
    ldrh	r5, [r1, #0]
    add	r0, r5, #0
    movs	r1, #14
    bl	__umodsi3
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #7
    ldr	r0, =OBJ_VRAM + 0x2C00
    add	r4, r4, r0
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #1
    bl	F_080B64E8
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
