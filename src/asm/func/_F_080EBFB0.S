.file "_F_080EBFB0.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r4, =UnkRam_03002F70
    add	r7, r4, #0
    ldr	r0, =0x0000FCFF
    add	r6, r0, #0
.L_loop:
    cmp	r5, #0
    beq	.L_skip
    ldr	r1, [r4, #0]
    ldrh	r0, [r1, #12]
    and	r0, r6
    strh	r0, [r1, #12]
    bl	F_080EBE9C
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, [r4, #0]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    ldrh	r2, [r0, #12]
    orr	r1, r2
    strh	r1, [r0, #12]
.L_skip_2:
    add	r4, #4
    add	r0, r7, #0
    add	r0, #12
    cmp	r4, r0
    bls	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
