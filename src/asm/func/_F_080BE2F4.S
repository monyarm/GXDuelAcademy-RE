.file "_F_080BE2F4.S"
.thumb
F_080BE2F4:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	F_080BE260
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r4, #2
    add	r1, r1, r0
    ldr	r0, =0x00004C08
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    lsr	r0, r1, #1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
