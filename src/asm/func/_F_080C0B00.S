.file "_F_080C0B00.S"
.thumb
F_080C0B00:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsl	r2, r1, #16
    lsr	r6, r1, #16
    lsr	r5, r2, #16
    ldr	r1, =0xFFF80000
    add	r2, r2, r1
    lsr	r4, r2, #16
    movs	r3, #0
    ldr	r1, =D_097F2F8C
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    cmp	r4, #120
    bls	.L_skip
    add	r5, r4, #0
    add	r0, r5, #0
    add	r0, #16
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    movs	r3, #128
    lsl	r3, r3, #5
.L_skip:
    add	r0, r6, #0
    add	r0, #13
    lsl	r0, r0, #16
    orr	r0, r5
    ldr	r2, =0x00004431
    movs	r1, #0
    bl	AddFlippedOamEntry
    movs	r5, #0
    lsl	r6, r6, #16
    ldr	r7, =CardListScreen + 0x1822
.L_loop:
    add	r0, r4, #0
    orr	r0, r6
    lsl	r2, r5, #2
    ldrb	r3, [r7, #0]
    lsl	r1, r3, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #6
    add	r2, r2, r1
    add	r2, #20
    movs	r3, #136
    lsl	r3, r3, #7
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r4, #32
    add	r5, #1
    cmp	r5, #2
    ble	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
