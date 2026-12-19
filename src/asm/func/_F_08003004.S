.file "_F_08003004.S"
.thumb
F_08003004:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    ldr	r1, =card_stats
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r5, r0, #20
    movs	r0, #240
    lsl	r0, r0, #21
    and	r0, r1
    lsr	r4, r0, #25
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r6, r1, #17
    ldr	r0, =0x00060056
    ldr	r2, =0x000073E2
    movs	r1, #64
    bl	AddOamEntry
    cmp	r5, #1
    blt	.L_return
    cmp	r5, #20
    ble	.L_skip
    cmp	r5, #22
    bgt	.L_return
    cmp	r6, #0
    beq	.L_return
    ldr	r0, =0x00150058
    ldr	r2, =0x000083E6
    movs	r1, #0
    bl	AddOamEntry
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r5, #0
    cmp	r5, r4
    bge	.L_return
    movs	r7, #176
    lsl	r7, r7, #13
    movs	r6, #0
.L_loop:
    cmp	r4, #9
    bhi	.L_skip_2
    lsl	r1, r5, #3
    movs	r0, #92
    sub	r0, r0, r1
    orr	r0, r7
    movs	r1, #0
    movs	r2, #1
    bl	AddOamEntry
    b	.L_skip_3
.L_skip_2:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	__divsi3
    add	r0, #20
    orr	r0, r7
    movs	r1, #0
    movs	r2, #1
    bl	AddOamEntry
.L_skip_3:
    add	r6, #80
    add	r5, #1
    cmp	r5, r4
    blt	.L_loop
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
