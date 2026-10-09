.file "_F_0800E158.S"
.thumb
    push	{lr}
    add	r3, r0, #0
    lsl	r2, r1, #16
    lsr	r2, r2, #16
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    movs	r1, #127
    and	r1, r3
    bl	F_0800E09C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
