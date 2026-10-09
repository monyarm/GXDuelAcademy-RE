.file "_F_080C88DC.S"
.thumb
    push	{r4, r5, lr}
    ldr	r5, =0x0202B000
    ldrh	r0, [r5, #14]
    add	r1, r0, #1
    strh	r1, [r5, #14]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #59
    bhi	.L_skip
    ldrh	r2, [r5, #14]
    ldr	r3, =0x0202B0C0
    movs	r0, #5
    movs	r1, #5
    bl	F_080C8874
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r4, =0x04000208
    movs	r3, #0
    strh	r3, [r4, #0]
    ldr	r2, =0x04000200
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    strh	r0, [r4, #0]
    ldr	r0, =0x04000014
    strh	r3, [r0, #0]
    add	r0, #4
    strh	r3, [r0, #0]
    movs	r0, #0
    strh	r0, [r5, #14]
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
