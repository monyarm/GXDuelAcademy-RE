.file "_F_080615CC.S"
.thumb
    push	{r4, r5, lr}
    sub	sp, #16
    add	r5, r0, #0
    ldr	r0, =0x00001405
    movs	r2, #128
    lsl	r2, r2, #9
    lsl	r2, r5
    lsr	r2, r2, #16
    movs	r1, #131
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    add	r1, sp, #12
    str	r1, [sp, #8]
    movs	r1, #255
    movs	r3, #32
    bl	F_08010A30
    add	r4, r0, #0
    cmp	r4, #0
    ble	.L_skip
    add	r0, sp, #12
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    add	r0, r5, #0
    bl	F_0801AAA4
    lsl	r1, r4, #5
    sub	r1, r1, r4
    lsl	r1, r1, #2
    add	r1, r1, r4
    lsl	r1, r1, #2
    add	r0, r5, #0
    bl	F_0801AD6C
.L_skip:
    add	sp, #16
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
