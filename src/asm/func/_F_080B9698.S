.file "_F_080B9698.S"
.thumb
F_080B9698:
    push	{r4, r5, lr}
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_1804_0
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    lsl	r4, r1, #26
    lsr	r4, r4, #31
    add	r2, #4
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r5, r1, #31
    movs	r1, #144
    lsl	r1, r1, #4
    add	r0, r0, r1
    movs	r1, #160
    lsl	r1, r1, #2
    bl	FastClearMemory
    cmp	r4, #0
    bne	.L_skip
    bl	F_080B2BC0
    b	.L_skip_2
    .ltorg
.L_skip:
    bl	F_080AE6A0
.L_skip_2:
    cmp	r5, #0
    bne	.L_skip_3
    bl	F_080B2D54
    b	.L_return
.L_skip_3:
    bl	F_080AE8F4
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
