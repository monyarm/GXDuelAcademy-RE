.file "_F_080A17E4.S"
.thumb
    push	{r4, lr}
    ldr	r0, =UnkRam_030030D0
    movs	r1, #210
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r0, #2
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    bl	DialogUpdateAndCheckBusy
    cmp	r0, #0
    beq	.L_return
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
