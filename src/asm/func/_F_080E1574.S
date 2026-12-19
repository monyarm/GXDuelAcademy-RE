.file "_F_080E1574.S"
.thumb
F_080E1574:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    add	r0, r1, #0
    add	r4, r2, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #0
    beq	.L_return
    ldr	r2, =BaseMemoryAddr
    sub	r1, r5, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldrh	r1, [r0, #4]
    lsr	r0, r1, #3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, r4
    bge	.L_skip
    sub	r1, r4, r0
    add	r0, r5, #0
    bl	F_080E58B8
.L_skip:
    cmp	r4, #0
    beq	.L_return
    lsl	r5, r5, #16
.L_loop:
    add	r0, r6, #0
    lsr	r1, r5, #16
    bl	F_080E5BA4
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
