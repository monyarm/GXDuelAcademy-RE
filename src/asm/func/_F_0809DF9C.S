.file "_F_0809DF9C.S"
.thumb
F_0809DF9C:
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
