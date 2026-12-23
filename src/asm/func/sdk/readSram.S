.file "readSram.S"
.thumb
ReadSram:
    push	{r4, r5, r6, lr}
    sub	sp, #128
    add	r4, r0, #0
    add	r5, r1, #0
.L_F_080F2268:
    add	r6, r2, #0
.L_F_080F226A:
    ldr	r2, =REG_WAITCNT
.L_F_080F226C:
    ldrh	r0, [r2, #0]
    ldr	r1, =0x0000FFFC
    and	r0, r1
    movs	r1, #3
.L_F_080F2274:
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r3, =F_080F223C+1
    movs	r0, #1
    bic	r3, r0
.L_F_080F227E:
    mov	r2, sp
    ldr	r0, =ReadSram+1
    ldr	r1, =F_080F223C+1
    sub	r0, r0, r1
    lsl	r0, r0, #15
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_080F229C:
    ldrh	r0, [r3, #0]
.L_F_080F229E:
    strh	r0, [r2, #0]
    add	r3, #2
    add	r2, #2
.L_F_080F22A4:
    sub	r0, r1, #1
    lsl	r0, r0, #16
.L_skip:
    lsr	r1, r0, #16
    cmp	r1, #0
    bne	.L_F_080F229C
    mov	r3, sp
.L_F_080F22B0:
    add	r3, #1
    add	r0, r4, #0
.L_F_080F22B4:
    add	r1, r5, #0
    add	r2, r6, #0
    bl	CallFunctionBxR3
.L_F_080F22BC:
    add	sp, #128
.L_F_080F22BE:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
