.file "_F_080D9098.S"
.thumb
F_080D9098:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    lsl	r3, r3, #16
    lsr	r4, r3, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =ShopState
    movs	r1, #104
    bl	CallsFastClearMemory
.L_skip:
    ldr	r0, =ShopState
    ldrh	r2, [r0, #4]
    add	r1, r2, r4
    add	r5, r0, #0
    cmp	r1, #99
    ble	.L_skip_2
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    cmp	r6, #0
    beq	.L_skip_3
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r7, #2
    add	r1, r1, r0
    ldr	r0, =0x00004C08
    add	r3, r1, r0
    ldrb	r2, [r3, #0]
    lsr	r0, r2, #1
    add	r0, r4, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #99
    bls	.L_skip_4
    movs	r0, #99
.L_skip_4:
    lsl	r1, r0, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
.L_skip_3:
    lsl	r0, r7, #1
    add	r1, r5, #6
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    add	r1, r2, r4
    strh	r1, [r0, #0]
    ldrh	r1, [r5, #4]
    add	r0, r1, r4
    strh	r0, [r5, #4]
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
