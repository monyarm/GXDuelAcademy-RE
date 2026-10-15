.file "_F_0809BCD4.S"
.thumb
    push	{r4, r5, lr}
    add	r5, r3, #0
    bl	F_0809BBD4
    cmp	r5, #0
    beq	.L_return
    movs	r0, #16
    movs	r1, #2
    bl	F_080DEE70
    add	r0, r5, #0
    bl	F_080DE72C
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    movs	r4, #64
    sub	r4, r4, r0
    ldr	r2, =0x00002001
    add	r0, r4, #0
    movs	r1, #2
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r4, #0
    movs	r1, #2
    movs	r2, #15
    add	r3, r5, #0
    bl	F_080E03B8
    ldr	r0, =OBJ_VRAM + 0x6200
    movs	r1, #0
    bl	F_080E0EA4
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
