.file "formatTimeMMSS.S"
.thumb
FormatTimeMMSS:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    movs	r1, #60
    bl	F_080F240C
    add	r6, r0, #0
    add	r0, r4, #0
    movs	r1, #60
    bl	F_080F24A4
    add	r4, r0, #0
    add	r0, r6, #0
    movs	r1, #10
    bl	F_080F240C
    movs	r1, #10
    bl	F_080F24A4
    add	r0, #48
    strb	r0, [r5, #0]
    add	r0, r6, #0
    movs	r1, #10
    bl	F_080F24A4
    add	r0, #48
    strb	r0, [r5, #1]
    movs	r0, #58
    strb	r0, [r5, #2]
    add	r0, r4, #0
    movs	r1, #10
    bl	F_080F240C
    movs	r1, #10
    bl	F_080F24A4
    add	r0, #48
    strb	r0, [r5, #3]
    add	r0, r4, #0
    movs	r1, #10
    bl	F_080F24A4
    add	r0, #48
    strb	r0, [r5, #4]
    movs	r0, #0
    strb	r0, [r5, #5]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
