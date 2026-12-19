.file "_F_080D2B94.S"
.thumb
F_080D2B94:
    push	{lr}
    ldr	r1, =CardListData
    ldr	r2, =CardListHalf_unk_70C0_0
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r2, #150
    lsl	r2, r2, #5
    add	r1, r1, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip
    bl	F_080D2AF0
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =UnkRam_0203B630
    ldr	r1, =0x000017A4
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFE01FF
    and	r1, r2
    str	r1, [r0, #0]
    movs	r0, #5
    bl	F_080B8B58
    bl	F_080D50C4
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
