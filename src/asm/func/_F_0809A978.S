.file "_F_0809A978.S"
.thumb
    push	{lr}
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    bl	BgResetOffsets
    movs	r0, #1
    pop	{r1}
    bx	r1
