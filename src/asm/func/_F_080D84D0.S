.file "_F_080D84D0.S"
.thumb
F_080D84D0:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    add	r6, r5, #0
    cmp	r1, #0
    beq	.L_skip
    movs	r4, #1
    ldr	r3, =ShopState
    movs	r7, #1
    add	r5, #PACK_COUNT - 1
.L_loop:
    add	r0, r5, #0
    movs	r1, #PACK_COUNT
    str	r3, [sp, #0]
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r3, [sp, #0]
    cmp	r2, #31
    bls	.L_skip_2
    add	r1, r2, #0
    sub	r1, #32
    ldr	r0, [r3, #108]
    lsr	r0, r1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, [r3, #104]
    lsr	r0, r2
.L_skip_3:
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip_4
    sub	r5, #1
    add	r4, #1
    cmp	r4, #PACK_COUNT - 1
    ble	.L_loop
    b	.L_skip_5
.L_skip:
    movs	r4, #1
    ldr	r3, =ShopState
    movs	r7, #1
.L_loop_2:
    add	r0, r5, r4
    movs	r1, #PACK_COUNT
    str	r3, [sp, #0]
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r3, [sp, #0]
    cmp	r2, #31
    bls	.L_skip_6
    add	r1, r2, #0
    sub	r1, #32
    ldr	r0, [r3, #108]
    lsr	r0, r1
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, [r3, #104]
    lsr	r0, r2
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_7
.L_skip_4:
    add	r6, r2, #0
    b	.L_skip_5
.L_skip_7:
    add	r4, #1
    cmp	r4, #PACK_COUNT - 1
    ble	.L_loop_2
.L_skip_5:
    add	r0, r6, #0
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
