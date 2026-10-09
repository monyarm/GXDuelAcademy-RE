.file "pushFormatStack.S"
.thumb
PushFormatStack:
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldrh	r3, [r2, #0]
    cmp	r3, #7
    bhi	.L_return
    lsl	r0, r3, #2
    add	r0, r0, r1
    str	r4, [r0, #0]
    add	r0, r3, #1
    strh	r0, [r2, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
