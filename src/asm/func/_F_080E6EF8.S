.file "_F_080E6EF8.S"
.thumb
F_080E6EF8:
    push	{lr}
    bl	F_080E1484
    bl	F_080E6E38
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00003856
    add	r1, r1, r2
    strh	r0, [r1, #0]
    pop	{r0}
    bx	r0
    .ltorg
