.file "_F_080AB888.S"
.thumb
F_080AB888:
    push	{r4, r5, r6, lr}
    ldr	r6, =CardListData + 0x70C4
    movs	r5, #0
    ldr	r1, =0x000070BE
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    bge	.L_skip
    add	r4, r6, #0
.L_loop:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #21
    bl	F_080C07CC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r0, #0
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r0, #2
    beq	.L_skip_3
    cmp	r0, #2
    bgt	.L_skip_4
    cmp	r0, #1
    beq	.L_skip_5
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r1, #3
    beq	.L_skip_6
    b	.L_skip_2
.L_skip_3:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    cmp	r0, #1
    ble	.L_skip_2
.L_skip_5:
    movs	r0, #1
    b	.L_return
.L_skip_6:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    cmp	r0, #2
    bgt	.L_skip_5
.L_skip_2:
    add	r4, #4
    add	r5, #1
    ldr	r1, =0x000070BE
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
