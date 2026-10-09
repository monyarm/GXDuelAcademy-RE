.file "_F_0809DF58.S"
.thumb
    push	{r4, lr}
    sub	sp, #4
    ldrh	r4, [r0, #0]
    movs	r0, #4
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #15
    movs	r2, #4
    movs	r3, #5
    bl	F_080ABBF8
    cmp	r0, #0
    beq	.L_skip
    cmp	r4, #0
    beq	.L_skip
    add	r0, r4, #0
    bl	F_0809FEE8
    ldr	r1, =0x03001820
    str	r0, [r1, #12]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    movs	r0, #1
    add	sp, #4
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
    push	{lr}
    ldrh	r1, [r0, #0]
    lsr	r2, r1, #15
    ldr	r3, =0x00007FFF
    and	r3, r1
    ldrh	r1, [r0, #2]
    cmp	r2, #1
    bne	.L_skip_2
    add	r0, r3, #0
    bl	F_080E6CAC
    b	.L_skip_3
    .ltorg
.L_skip_2:
    add	r0, r3, #0
    bl	F_080E6C4C
.L_skip_3:
    movs	r0, #1
    pop	{r1}
    bx	r1
