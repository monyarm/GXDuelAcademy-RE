.file "_F_080CB8E8.S"
.thumb
    push	{r4, lr}
    movs	r4, #0
    movs	r0, #14
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip
    movs	r0, #16
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    ldr	r4, =0x000004BF
    cmp	r0, #0
    bne	.L_skip
    sub	r4, #210
.L_skip:
    cmp	r4, #0
    bne	.L_skip_2
    ldr	r4, =0x000003AA
.L_skip_2:
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
