.file "_F_08015A40.S"
.thumb
    push	{lr}
    sub	sp, #12
    mov	r2, sp
    movs	r3, #8
    bl	F_080159B8
    mov	r0, sp
    ldrb	r0, [r0, #2]
    lsr	r0, r0, #5
    add	sp, #12
    pop	{r1}
    bx	r1
