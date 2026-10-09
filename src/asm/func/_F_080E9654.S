.file "_F_080E9654.S"
.thumb
    push	{lr}
    movs	r0, #81
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #11
    b	.L_return
.L_skip:
    movs	r0, #80
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #7
    b	.L_return
.L_skip_2:
    movs	r0, #9
.L_return:
    pop	{r1}
    bx	r1
