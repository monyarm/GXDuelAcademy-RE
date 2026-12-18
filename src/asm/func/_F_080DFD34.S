.file "_F_080DFD34.S"
.thumb
F_080DFD34:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r8, r1
    add	r5, r2, #0
    lsl	r0, r0, #24
    lsl	r3, r3, #24
    lsr	r7, r3, #24
    lsr	r0, r0, #21
    ldr	r1, =debug_font
    add	r6, r0, r1
    movs	r0, #4
    mov	r9, r0
.L_loop:
    ldrh	r4, [r6, #0]
    add	r6, #2
    lsl	r0, r4, #24
    lsr	r0, r0, #24
    add	r2, r5, #0
    add	r5, #1
    mov	r1, r8
    add	r3, r7, #0
    bl	JustReturns_080DF228
    lsr	r4, r4, #8
    add	r2, r5, #0
    add	r5, #1
    add	r0, r4, #0
    mov	r1, r8
    add	r3, r7, #0
    bl	JustReturns_080DF228
    movs	r0, #1
    neg	r0, r0
    add	r9, r0
    mov	r0, r9
    cmp	r0, #0
    bne	.L_loop
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
