.file "_F_080B8634.S"
.thumb
F_080B8634:
    push	{r4, lr}
    ldr	r4, =CardListData
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_180C_0
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r1, =0x0000E189
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #3
    bne	.L_return
.L_skip:
    ldr	r1, =CardListData_unk_E194
    add	r0, r4, r1
    ldrb	r2, [r0, #0]
    movs	r0, #108
    movs	r1, #3
    bl	F_080AD4B8
    ldr	r1, =CardListData_unk_E196
    add	r0, r4, r1
    ldrb	r2, [r0, #0]
    movs	r0, #132
    movs	r1, #3
    bl	F_080AD4B8
    ldr	r1, =CardListData_unk_E195
    add	r0, r4, r1
    ldrb	r2, [r0, #0]
    movs	r0, #156
    movs	r1, #3
    bl	F_080AD4B8
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
