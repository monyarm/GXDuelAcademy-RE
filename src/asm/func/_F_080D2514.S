.file "_F_080D2514.S"
.thumb
F_080D2514:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r5, #0
    ldr	r6, =ShopState
    add	r4, r0, #1
.L_loop:
    add	r0, r4, #0
    movs	r1, #PACK_COUNT
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    lsl	r0, r2, #1
    add	r1, r6, #6
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    add	r0, r2, #0
    b	.L_return
    .ltorg
.L_skip:
    add	r4, #1
    add	r5, #1
    cmp	r5, #PACK_COUNT - 1
    ble	.L_loop
    movs	r0, #PACK_COUNT
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
