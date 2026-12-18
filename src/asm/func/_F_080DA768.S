.file "_F_080DA768.S"
.thumb
F_080DA768:
    push	{r4, lr}
    ldr	r4, =UnkRam_02019E60
    ldrh	r0, [r4, #6]
    add	r1, r0, #1
    strh	r1, [r4, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #6
    bl	FastModulo
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    bl	F_080DA6AC
.L_skip:
    movs	r0, #1
    ldrb	r1, [r4, #5]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    ldrh	r0, [r4, #14]
    add	r0, #1
    strh	r0, [r4, #14]
    ldr	r1, =REG_BG0VOFS
    lsl	r0, r0, #16
    lsr	r0, r0, #18
    strh	r0, [r1, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
