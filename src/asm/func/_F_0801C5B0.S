.file "_F_0801C5B0.S"
.thumb
    push	{r4, lr}
    ldr	r4, =UnkRam_020214E0
    ldrh	r0, [r4, #2]
    bl	F_0800EC14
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
