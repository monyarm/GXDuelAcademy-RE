.file "_F_080D941C.S"
.thumb
F_080D941C:
    push	{r4, r5, r6, lr}
    ldr	r0, =REG_VCOUNT
    ldrh	r0, [r0, #0]
    add	r2, r0, #0
    ldr	r0, =ShopState
    add	r1, r0, #0
    add	r1, #115
    ldrb	r1, [r1, #0]
    lsr	r3, r1, #3
    add	r4, r0, #0
    add	r4, #116
    movs	r5, #31
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    lsl	r0, r0, #5
    orr	r0, r3
    add	r0, #92
    cmp	r2, r0
    blt	.L_skip
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r6, #128
    lsl	r6, r6, #4
    add	r1, r6, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003F4C
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r2, =REG_BG3VOFS
    add	r0, r5, #0
    ldrb	r4, [r4, #0]
    and	r0, r4
    lsl	r0, r0, #5
    orr	r0, r3
    movs	r3, #128
    lsl	r3, r3, #1
    add	r1, r3, #0
    sub	r1, r1, r0
    strh	r1, [r2, #0]
    b	.L_return
    .ltorg
.L_skip:
    ldr	r1, =REG_BLDCNT
    ldr	r6, =0x00003F44
    add	r0, r6, #0
    strh	r0, [r1, #0]
    cmp	r2, #91
    bls	.L_skip_2
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000F7FF
    and	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #128
    lsl	r0, r0, #19
    ldrh	r1, [r0, #0]
    movs	r3, #128
    lsl	r3, r3, #4
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
.L_skip_3:
    ldr	r1, =REG_BG3VOFS
    movs	r0, #0
    strh	r0, [r1, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
