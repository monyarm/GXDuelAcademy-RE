.file "dialogFormatSetup.S"
.thumb
DialogFormatSetup:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r0, =0x03000040
    movs	r4, #228
    lsl	r4, r4, #1
    add	r0, r0, r4
    ldr	r4, [r0, #0]
    cmp	r4, #0
    beq	.L_return
    movs	r0, #0
    strh	r3, [r4, #14]
    strh	r1, [r4, #16]
    strh	r2, [r4, #18]
    strh	r0, [r4, #20]
    strh	r0, [r4, #22]
    strh	r0, [r4, #24]
    str	r0, [r4, #0]
    strh	r0, [r4, #60]
    movs	r2, #0
    add	r1, r4, #0
    add	r1, #28
.L_loop:
    stmia	r1!, {r2}
    add	r0, #1
    cmp	r0, #7
    bls	.L_loop
    movs	r0, #162
    lsl	r0, r0, #1
    add	r2, r4, r0
    movs	r1, #0
    movs	r0, #1
    strh	r0, [r2, #0]
    movs	r2, #163
    lsl	r2, r2, #1
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r2, #2
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r2, #2
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r2, #2
    add	r0, r4, r2
    strh	r1, [r0, #0]
    movs	r0, #168
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #16
    str	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r2, r4, r1
    sub	r0, #19
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #5
    neg	r1, r1
    and	r0, r1
    sub	r1, #12
    and	r0, r1
    sub	r1, #16
    and	r0, r1
    strb	r0, [r2, #0]
    add	r0, r3, #0
    bl	GameUiStringById
    str	r0, [r4, #64]
    bl	F_080BD478
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
