.file "_F_08015A24.S"
.thumb
    push	{lr}
    sub	sp, #12
    mov	r2, sp
    movs	r3, #24
    bl	F_080159B8
    mov	r0, sp
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    add	sp, #12
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
