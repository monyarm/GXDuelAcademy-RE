.file "_F_080D981C.S"
.thumb
F_080D981C:
    push	{r4, r5, lr}
    movs	r5, #0
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r4, #0
.L_loop:
    add	r0, r4, #0
    bl	F_080BDC30
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r5, r0
    bcs	.L_skip
    add	r5, r0, #0
.L_skip:
    add	r4, #1
    cmp	r4, #PACK_COUNT - 1
    ble	.L_loop
    ldr	r2, =ShopState
    add	r1, r5, #7
    asr	r1, r1, #3
    add	r1, #2
    add	r2, #114
    movs	r0, #63
    and	r1, r0
    lsl	r1, r1, #3
    ldr	r0, =0xFFFFFE07
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
