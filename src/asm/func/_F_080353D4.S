.file "_F_080353D4.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    bl	F_08032CE4
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_08032270
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    push	{lr}
    movs	r0, #0
    bl	F_08010BEC
    cmp	r0, #2
    bgt	.L_skip_2
    movs	r0, #1
    bl	F_08010BEC
    cmp	r0, #2
    bgt	.L_skip_2
    movs	r0, #1
    b	.L_return_2
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r1}
    bx	r1
