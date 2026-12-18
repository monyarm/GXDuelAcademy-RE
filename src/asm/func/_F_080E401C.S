.file "_F_080E401C.S"
.thumb
F_080E401C:
    push	{r4, lr}
    add	r3, r0, #0
    ldr	r0, [r3, #0]
    ldrh	r2, [r0, #32]
    add	r0, #34
    strh	r2, [r3, #14]
    lsl	r1, r2, #2
    add	r0, r0, r1
    str	r0, [r3, #4]
    movs	r4, #0
    cmp	r4, r2
    bcs	.L_skip
    add	r1, r0, #0
.L_loop:
    ldrh	r0, [r1, #0]
    add	r1, #2
    lsl	r0, r0, #5
    add	r1, r1, r0
    add	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, r2
    bcc	.L_loop
    str	r1, [r3, #4]
.L_skip:
    ldr	r0, [r3, #4]
    ldrh	r1, [r0, #0]
    add	r0, #2
    str	r0, [r3, #4]
    movs	r0, #0
    strh	r1, [r3, #10]
    strh	r0, [r3, #12]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
