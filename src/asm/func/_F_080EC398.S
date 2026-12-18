.file "_F_080EC398.S"
.thumb
F_080EC398:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r2, =UnkRam_03001800
    movs	r4, #0
    ldr	r0, =MapScreen
    ldr	r1, =0x0000FCFF
    mov	ip, r1
    add	r3, r0, #0
    add	r3, #16
    movs	r6, #1
.L_loop:
    cmp	r5, #0
    beq	.L_skip
    add	r0, r6, #0
    ldrh	r7, [r3, #0]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, [r2, #0]
    mov	r0, ip
    ldrh	r7, [r1, #12]
    and	r0, r7
    strh	r0, [r1, #12]
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, [r2, #0]
    movs	r7, #128
    lsl	r7, r7, #2
    add	r1, r7, #0
    ldrh	r7, [r0, #12]
    orr	r1, r7
    strh	r1, [r0, #12]
.L_skip_2:
    add	r2, #12
    add	r3, #2
    add	r4, #1
    cmp	r4, #7
    bls	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
