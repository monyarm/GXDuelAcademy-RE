.file "_F_080EBD78.S"
.thumb
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =UnkRam_03002ED0
    ldr	r1, [r0, #0]
    ldr	r0, =0x0000FCFF
    ldrh	r2, [r1, #12]
    and	r0, r2
    strh	r0, [r1, #12]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r3, =UnkRam_03002ED0
    ldr	r1, [r3, #0]
    movs	r0, #128
    lsl	r0, r0, #2
    add	r2, r0, #0
    ldrh	r0, [r1, #12]
    orr	r0, r2
    strh	r0, [r1, #12]
    movs	r4, #0
    add	r3, #12
.L_loop:
    ldmia	r3!, {r1}
    ldrh	r0, [r1, #12]
    orr	r0, r2
    strh	r0, [r1, #12]
    add	r4, #1
    cmp	r4, #3
    bls	.L_loop
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
