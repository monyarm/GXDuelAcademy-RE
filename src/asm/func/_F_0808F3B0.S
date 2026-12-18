.file "_F_0808F3B0.S"
.thumb
F_0808F3B0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    mov	r9, r1
    mov	r8, r2
    mov	sl, r3
    mov	r0, r9
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    mov	r0, sl
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	sl, r0
    lsl	r4, r6, #16
    lsr	r4, r4, #16
    lsr	r6, r6, #16
    lsl	r5, r6, #16
    add	r0, r4, #0
    orr	r0, r5
    mov	r1, r9
    mov	r3, sl
    bl	F_0808F314
    movs	r0, #32
    add	r8, r0
    add	r7, r4, #0
    add	r7, #8
    orr	r5, r7
    add	r0, r5, #0
    mov	r1, r9
    mov	r2, r8
    mov	r3, sl
    bl	F_0808F314
    movs	r0, #32
    add	r8, r0
    add	r6, #8
    lsl	r6, r6, #16
    orr	r4, r6
    add	r0, r4, #0
    mov	r1, r9
    mov	r2, r8
    mov	r3, sl
    bl	F_0808F314
    movs	r0, #32
    add	r8, r0
    orr	r7, r6
    add	r0, r7, #0
    mov	r1, r9
    mov	r2, r8
    mov	r3, sl
    bl	F_0808F314
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
