.file "_F_080159F4.S"
.thumb
F_080159F4:
    push	{lr}
    sub	sp, #12
    mov	r2, sp
    movs	r3, #2
    bl	F_080159B8
    ldr	r0, [sp, #8]
    add	sp, #12
    pop	{r1}
    bx	r1
