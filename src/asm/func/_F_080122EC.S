.file "_F_080122EC.S"
.thumb
    push	{lr}
    sub	sp, #4
    movs	r1, #0
    str	r1, [sp, #0]
    mov	r1, sp
    movs	r2, #0
    bl	F_08011C10
    ldr	r0, [sp, #0]
    add	sp, #4
    pop	{r1}
    bx	r1
