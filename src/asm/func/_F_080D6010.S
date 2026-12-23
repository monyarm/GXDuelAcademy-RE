.file "_F_080D6010.S"
.thumb
F_080D6010:
    push	{r4, r5, lr}
    ldr	r4, =ScreenWork
    ldrb	r0, [r4, #19]
    lsr	r1, r0, #4
    movs	r5, #15
    add	r0, r5, #0
    ldrb	r2, [r4, #20]
    and	r0, r2
    lsl	r0, r0, #4
    orr	r0, r1
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_4
    b	.L_return
.L_skip_3:
    bl	F_080D6174
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_return
    ldrh	r0, [r4, #10]
    ldr	r2, =ScreenWork + 0x20
    ldr	r3, =UnkRam_0202B540
    movs	r1, #0
    bl	F_08003B5C
    ldrb	r3, [r4, #19]
    lsr	r0, r3, #4
    add	r1, r5, #0
    ldrb	r2, [r4, #20]
    and	r1, r2
    lsl	r1, r1, #4
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r5
    lsl	r2, r2, #4
    add	r0, r5, #0
    and	r0, r3
    orr	r0, r2
    strb	r0, [r4, #19]
    lsr	r1, r1, #4
    and	r1, r5
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #20]
    and	r0, r3
    orr	r0, r1
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	F_08003BDC
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_return
    bl	F_080D6EDC
    ldrh	r0, [r4, #10]
    bl	F_080D6A70
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #3
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldrb	r3, [r4, #19]
    lsr	r0, r3, #4
    add	r1, r5, #0
    ldrb	r2, [r4, #20]
    and	r1, r2
    lsl	r1, r1, #4
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r5
    lsl	r2, r2, #4
    add	r0, r5, #0
    and	r0, r3
    orr	r0, r2
    strb	r0, [r4, #19]
    lsr	r1, r1, #4
    and	r1, r5
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #20]
    and	r0, r3
    orr	r0, r1
    b	.L_skip_5
.L_skip_4:
    bl	F_080D57D8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_return
    bl	AskToBuyPasswordCard
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #16]
    and	r0, r1
    strb	r0, [r4, #16]
    add	r0, r5, #0
    ldrb	r2, [r4, #19]
    and	r0, r2
    strb	r0, [r4, #19]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #20]
    and	r0, r3
.L_skip_5:
    strb	r0, [r4, #20]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
