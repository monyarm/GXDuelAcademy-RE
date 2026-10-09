.file "_F_080C43D0.S"
.thumb
    push	{lr}
    sub	sp, #4
    movs	r1, #0
    mov	r0, sp
    strh	r1, [r0, #0]
    bl	F_080C6CF0
.L_loop:
    mov	r0, sp
    bl	F_080C42B8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop
    movs	r0, #1
    add	sp, #4
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
