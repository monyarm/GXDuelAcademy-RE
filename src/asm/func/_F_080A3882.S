.file "_F_080A3882.S"
.thumb
    ldr	r0, [sp, #0]
    add	sp, #32
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    lsl	r0, r1, #0
    lsl	r0, r0, #16
    .hword 0xFFFC, 0x0000   @ vrev64.<illegal	width 64>	d16, d0
    lsl	r2, r1, #0
    lsl	r0, r0, #16
    lsl	r4, r1, #0
    lsl	r0, r0, #16
    sub	r7, #63
    .hword 0x0000
    add	r0, r4, r0
    lsl	r0, r0, #12
