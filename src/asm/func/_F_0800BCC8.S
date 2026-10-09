.file "_F_0800BCC8.S"
.thumb
    push	{lr}
    movs	r0, #0
    bl	F_0808B7DC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
