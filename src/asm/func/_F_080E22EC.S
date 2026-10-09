.file "_F_080E22EC.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    lsl	r0, r1, #2
    add	r0, r0, r1
    add	r1, r0, #5
    add	r0, r1, #0
    movs	r1, #10
    bl	F_080F240C
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
