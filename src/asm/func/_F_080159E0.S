.file "_F_080159E0.S"
.thumb
F_080159E0:
    push	{lr}
    sub	sp, #12
    mov	r2, sp
    movs	r3, #1
    bl	F_080159B8
    ldr	r0, [sp, #4]
    add	sp, #12
    pop	{r1}
    bx	r1
