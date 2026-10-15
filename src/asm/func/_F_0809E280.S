.file "_F_0809E280.S"
.thumb
    push	{lr}
    ldr	r2, =table_17D6FAC
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    add	r0, r1, #0
    bl	CallFunctionBxR2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .ltorg
