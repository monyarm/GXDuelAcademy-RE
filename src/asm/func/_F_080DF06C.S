.file "_F_080DF06C.S"
.thumb
    push	{lr}
    bl	F_080DEE70
    ldr	r1, =0x02006190
    movs	r0, #128
    ldrb	r2, [r1, #15]
    orr	r0, r2
    strb	r0, [r1, #15]
    pop	{r0}
    bx	r0
    .ltorg
