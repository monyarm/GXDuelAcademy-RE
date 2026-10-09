.file "_F_080DC924.S"
.thumb
    push	{lr}
    ldr	r2, [r0, #0]
    lsl	r0, r2, #26
    lsr	r0, r0, #26
    lsl	r1, r2, #22
    lsr	r1, r1, #28
    lsl	r2, r2, #16
    lsr	r2, r2, #26
    bl	F_080DC880
    movs	r1, #7
    bl	F_080F24A4
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
