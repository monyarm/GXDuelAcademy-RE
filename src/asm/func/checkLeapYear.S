.file "checkLeapYear.S"
.thumb
CheckLeapYear:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r5, r4, #0
    movs	r1, #200
    lsl	r1, r1, #1
    add	r0, r4, #0
    bl	FastModulo
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    movs	r1, #100
    bl	FastModulo
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #3
    and	r5, r0
    cmp	r5, #0
    beq	.L_skip
.L_skip_2:
    movs	r0, #0
    b	.L_return
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
