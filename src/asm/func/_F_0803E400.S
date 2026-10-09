.file "_F_0803E400.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r6, #15
    ldrb	r2, [r4, #8]
    and	r6, r2
    cmp	r6, #1
    bne	.L_skip
    ldrb	r5, [r4, #9]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r2, r5, #0
    movs	r3, #4
    bl	F_0801A5BC
    ldrb	r4, [r4, #0]
    and	r6, r4
    movs	r0, #3
    cmp	r6, #0
    beq	.L_skip_2
    ldr	r0, =0x00008003
.L_skip_2:
    add	r1, r5, #0
    bl	F_08022084
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
