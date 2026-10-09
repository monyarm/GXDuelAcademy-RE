.file "_F_08012304.S"
.thumb
    push	{lr}
    sub	sp, #4
    movs	r1, #0
    str	r1, [sp, #0]
    mov	r2, sp
    bl	F_08011C10
    ldr	r0, [sp, #0]
    add	sp, #4
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
