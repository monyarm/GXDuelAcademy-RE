.file "_F_080A97F8.S"
.thumb
F_080A97F8:
    push	{r4, r5, lr}
    ldr	r4, =ScreenWork
    ldrb	r5, [r4, #2]
    lsl	r3, r5, #24
    lsr	r0, r3, #28
    cmp	r0, #7
    bhi	.L_skip
    ldrh	r1, [r4, #20]
    lsl	r0, r1, #22
    lsr	r0, r0, #28
    movs	r1, #26
    add	r2, r0, #0
    mul	r2, r1
    ldrb	r1, [r4, #20]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    ldr	r1, =keyboard_en
    add	r0, r0, r1
    add	r2, r2, r0
    lsr	r1, r3, #28
    add	r1, #1
    lsl	r1, r1, #4
    movs	r0, #15
    and	r0, r5
    orr	r0, r1
    strb	r0, [r4, #2]
    lsr	r0, r3, #28
    add	r1, r4, #4
    add	r0, r0, r1
    ldrb	r1, [r2, #0]
    strb	r1, [r0, #0]
    bl	F_080A9CCC
    movs	r0, #1
    bl	F_080E6D88
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #3
    bl	F_080E6D88
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
