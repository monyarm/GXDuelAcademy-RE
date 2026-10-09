.file "_F_080E22D4.S"
.thumb
    push	{lr}
    add	r0, #5
    movs	r1, #10
    bl	F_080F240C
    add	r1, r0, #0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
