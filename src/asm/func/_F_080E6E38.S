.file "_F_080E6E38.S"
.thumb
F_080E6E38:
    push	{r4, lr}
    ldr	r0, =0x00000573
    ldr	r2, =BaseMemoryAddr
    ldr	r3, =0x00003856
    add	r1, r2, r3
    cmp	r2, r1
    beq	.L_return
    add	r3, r1, #0
.L_loop:
    ldrh	r4, [r2, #0]
    add	r1, r4, r0
    lsl	r1, r1, #16
    add	r2, #2
    ldr	r0, =0xFFFF0000
    eor	r1, r0
    lsr	r0, r1, #16
    cmp	r2, r3
    bne	.L_loop
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
