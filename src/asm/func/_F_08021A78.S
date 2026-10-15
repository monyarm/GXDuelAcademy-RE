.file "_F_08021A78.S"
.thumb
    push	{lr}
    add	r3, r0, #0
    lsl	r2, r1, #16
    lsr	r2, r2, #16
    ldr	r0, =UnkRam_02020C20
    add	r1, r3, #0
    bl	F_080205E0
    pop	{r0}
    bx	r0
    .ltorg
