.file "_F_08071890.S"
.thumb
    push	{lr}
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    strb	r1, [r0, #0]
    strb	r2, [r0, #1]
    movs	r1, #1
    and	r3, r1
    movs	r1, #2
    neg	r1, r1
    ldrb	r2, [r0, #2]
    and	r1, r2
    orr	r1, r3
    strb	r1, [r0, #2]
    bl	F_08071778
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
