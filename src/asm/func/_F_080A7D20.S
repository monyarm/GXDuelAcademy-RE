.file "_F_080A7D20.S"
.thumb
    push	{r4, lr}
    ldr	r0, =0x03000040
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    ldr	r0, =0x00000544
    add	r1, r4, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	F_08001F60
.L_skip:
    ldr	r1, =0x04000010
    add	r0, r4, #0
    add	r0, #82
    ldrh	r0, [r0, #0]
    strh	r0, [r1, #0]
    add	r1, #2
    add	r0, r4, #0
    add	r0, #84
    ldrh	r0, [r0, #0]
    strh	r0, [r1, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
