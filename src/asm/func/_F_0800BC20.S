.file "_F_0800BC20.S"
.thumb
    push	{lr}
    movs	r0, #1
    bl	F_0808B7DC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    push	{lr}
    bl	F_0808BA24
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    bl	F_0808BA5C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    bl	F_0808BB60
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    bl	F_08009EB0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
