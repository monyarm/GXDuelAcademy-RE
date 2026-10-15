.file "_F_0809C8E4.S"
.thumb
    push	{lr}
    ldr	r1, =UnkRam_03002EB8
    ldrh	r0, [r1, #4]
    ldrh	r1, [r1, #6]
    bl	F_0809C854
    pop	{r0}
    bx	r0
    .ltorg
