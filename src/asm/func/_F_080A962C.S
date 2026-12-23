.file "_F_080A962C.S"
.thumb
F_080A962C:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    movs	r7, #0
    ldrh	r5, [r6, #0]
    bl	AddHandakuten
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    ldr	r1, =table_17EDD48
    b	.L_skip_2
    .ltorg
.L_loop:
    add	r1, #2
    add	r0, #1
.L_skip_2:
    cmp	r0, #5
    bgt	.L_skip_3
    ldrh	r2, [r1, #0]
    cmp	r5, r2
    bcc	.L_loop
    sub	r4, r5, r2
    movs	r1, #3
    bl	__modsi3
    cmp	r0, #0
    bne	.L_skip_4
    cmp	r4, #3
    ble	.L_skip_4
    sub	r4, #1
.L_skip_4:
    movs	r7, #1
.L_skip_3:
    cmp	r4, #10
    ble	.L_skip_5
    movs	r7, #0
.L_skip_5:
    cmp	r7, #0
    bne	.L_skip_6
    ldr	r0, =0x00008345
    cmp	r5, r0
    bne	.L_skip_7
    ldr	r1, =0x00008394
    add	r0, r1, #0
    b	.L_skip_8
    .ltorg
.L_skip_6:
    movs	r0, #1
    and	r4, r0
    cmp	r4, #0
    bne	.L_skip_7
.L_skip:
    add	r0, r5, #1
.L_skip_8:
    strh	r0, [r6, #0]
    movs	r0, #1
    b	.L_return
.L_skip_7:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
