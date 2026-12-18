.file "_F_0801C534.S"
.thumb
F_0801C534:
    push	{r4, lr}
    ldr	r4, =UnkRam_020214E0
    ldrh	r1, [r4, #0]
    lsr	r0, r1, #15
    ldrh	r2, [r4, #2]
    ldrh	r3, [r4, #4]
    ldrh	r1, [r4, #6]
    bl	F_0800E918
    movs	r0, #145
    lsl	r0, r0, #4
    add	r4, r4, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
