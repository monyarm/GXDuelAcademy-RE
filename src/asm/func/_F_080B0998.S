.file "_F_080B0998.S"
.thumb
F_080B0998:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    lsl	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r0, r3, #19
    lsl	r0, r0, #12
    add	r4, r4, r0
    movs	r0, #224
    lsl	r0, r0, #11
    and	r0, r3
    lsr	r0, r0, #9
    add	r4, r4, r0
    lsr	r7, r2, #11
    movs	r6, #2
.L_loop:
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #96
    bl	F_080E1C9C
    movs	r0, #128
    lsl	r0, r0, #3
    add	r5, r5, r0
    add	r4, r4, r7
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    add	r0, r5, #0
    movs	r1, #96
    bl	FastClearMemory
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
