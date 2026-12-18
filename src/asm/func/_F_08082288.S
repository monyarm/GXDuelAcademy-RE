.file "_F_08082288.S"
.thumb
F_08082288:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    lsl	r1, r1, #24
    lsr	r5, r1, #24
    lsl	r2, r2, #7
    neg	r4, r2
    add	r0, r4, #0
    movs	r1, #20
    bl	F_080F24A4
    cmp	r0, #4
    ble	.L_skip
    add	r0, r4, #0
    movs	r1, #20
    bl	F_080F240C
    add	r0, #1
    b	.L_skip_2
.L_skip:
    add	r0, r4, #0
    movs	r1, #20
    bl	F_080F240C
.L_skip_2:
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r0, r5, r0
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    ldr	r1, =sine_table
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r0, r0, #1
    add	r0, r0, r1
    movs	r2, #0
    ldrsh	r0, [r0, r2]
    mul	r0, r6
    cmp	r0, #0
    bge	.L_skip_3
    add	r0, #255
.L_skip_3:
    asr	r0, r0, #8
    add	r2, r0, #0
    add	r2, #120
    add	r0, r5, #0
    add	r0, #32
    and	r0, r3
    lsl	r0, r0, #1
    add	r0, r0, r1
    movs	r1, #0
    ldrsh	r0, [r0, r1]
    mul	r0, r6
    cmp	r0, #0
    bge	.L_skip_4
    add	r0, #255
.L_skip_4:
    asr	r1, r0, #8
    add	r1, #64
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    orr	r0, r1
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
