.file "_F_080DC8FC.S"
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
    pop	{r1}
    bx	r1
