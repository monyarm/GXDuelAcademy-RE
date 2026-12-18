.file "_F_080A89F8.S"
.thumb
F_080A89F8:
    push	{lr}
    ldr	r3, =ScreenWork
    ldrh	r2, [r3, #0]
    movs	r1, #240
    lsl	r1, r1, #3
    add	r0, r1, #0
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    add	r0, r1, #0
    orr	r0, r2
    strh	r0, [r3, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r0, r2, #21
    lsr	r0, r0, #28
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #7
    ldr	r1, =0xFFFFF87F
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #0]
.L_skip_2:
    bl	F_080AA048
    bl	F_080A9D9C
    movs	r0, #0
    bl	F_080E6D88
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
