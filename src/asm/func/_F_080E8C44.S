.file "_F_080E8C44.S"
.thumb
    push	{r4, lr}
    ldr	r4, =ScreenWork
    add	r0, r4, #0
    movs	r1, #88
    bl	CallsFastClearMemory
    bl	CheckConsistencyYUGIOHGX
    strh	r0, [r4, #0]
    movs	r1, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip
    movs	r1, #1
.L_skip:
    strh	r1, [r4, #2]
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
