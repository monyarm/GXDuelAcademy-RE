.file "_F_080D6A70.S"
.thumb
F_080D6A70:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    beq	.L_return
    add	r0, r4, #0
    bl	F_080D65DC
    add	r0, r4, #0
    bl	F_080D6688
    add	r0, r4, #0
    bl	F_080D6708
    add	r0, r4, #0
    bl	F_080D677C
    add	r0, r4, #0
    bl	F_080D67C8
    add	r0, r4, #0
    bl	F_080D688C
    ldr	r3, =VRAM + 0x1040
    movs	r0, #1
    movs	r1, #0
.L_loop_2:
    add	r4, r1, #1
    movs	r2, #13
.L_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r3, #0]
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    add	r3, #36
    add	r1, r4, #0
    cmp	r1, #17
    ble	.L_loop_2
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
