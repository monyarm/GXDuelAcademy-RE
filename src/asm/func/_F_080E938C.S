.file "_F_080E938C.S"
.thumb
    push	{r4, lr}
    movs	r4, #0
    ldr	r0, =0x03000040
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =0x0202B0C0
    strh	r4, [r0, #2]
    movs	r4, #1
    movs	r0, #2
    bl	F_080E6D88
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #8
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =0x0202B0C0
    movs	r0, #1
    strh	r0, [r1, #2]
    movs	r4, #1
    bl	F_080E6D88
.L_skip_2:
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
