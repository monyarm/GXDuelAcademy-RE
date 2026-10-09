.file "_F_08005D5C.S"
.thumb
    push	{r4, lr}
    movs	r4, #0
    ldr	r0, =0x02019F00
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #6
    beq	.L_skip
    bl	F_08026250
    lsl	r0, r0, #16
    lsr	r4, r0, #16
.L_skip:
    bl	F_0800624C
    cmp	r4, #0
    beq	.L_skip_2
    bl	F_0800BC20
.L_skip_2:
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
