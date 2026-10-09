.file "_F_0803209C.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #23
    lsr	r1, r1, #24
    movs	r2, #250
    lsl	r2, r2, #2
    bl	F_08030280
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
