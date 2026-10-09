.file "_F_0803B40C.S"
.thumb
    push	{lr}
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #2
    bl	F_0801B28C
    movs	r0, #0
    pop	{r1}
    bx	r1
