.file "stringConcatenateWithInt.S"
.thumb
StringConcatenateWithInt:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #12
    add	r5, r1, #0
    add	r7, r0, #0
    movs	r1, #48
    mov	r0, sp
    add	r0, #10
.L_loop:
    strb	r1, [r0, #0]
    sub	r0, #1
    cmp	r0, sp
    bge	.L_loop
    mov	r1, sp
    movs	r0, #0
    strb	r0, [r1, #11]
    movs	r6, #10
.L_loop_2:
    mov	r0, sp
    add	r4, r0, r6
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F24A4
    add	r0, #48
    strb	r0, [r4, #0]
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F240C
    add	r5, r0, #0
    sub	r6, #1
    cmp	r5, #0
    ble	.L_skip
    cmp	r6, #0
    bgt	.L_loop_2
.L_skip:
    add	r0, r6, #1
    mov	r2, sp
    add	r1, r2, r0
    add	r0, r7, #0
    bl	F_080E1E20
    add	sp, #12
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
