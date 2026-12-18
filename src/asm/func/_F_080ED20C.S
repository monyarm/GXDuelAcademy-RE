.file "_F_080ED20C.S"
.thumb
F_080ED20C:
    push	{r4, r5, r6, r7, lr}
    movs	r2, #0
    ldr	r0, =UnkRam_03002F10
    add	r3, r0, #0
    ldrh	r0, [r3, #34]
    cmp	r2, r0
    bcs	.L_skip
    add	r5, r3, #0
    ldr	r6, =0x0000FCFF
    add	r4, r3, #4
.L_loop:
    ldmia	r4!, {r1}
    add	r0, r6, #0
    ldrh	r7, [r1, #12]
    and	r0, r7
    strh	r0, [r1, #12]
    add	r2, #1
    ldrh	r0, [r5, #34]
    cmp	r2, r0
    bcc	.L_loop
.L_skip:
    movs	r0, #30
    strh	r0, [r3, #32]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
