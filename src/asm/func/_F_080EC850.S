.file "_F_080EC850.S"
.thumb
F_080EC850:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =UnkRam_03001860
    movs	r5, #16
    movs	r1, #0
.L_loop_3:
    movs	r2, #26
    ldrsh	r0, [r4, r2]
    add	r7, r4, #0
    add	r7, #28
    add	r6, r1, #1
    cmp	r0, #0
    beq	.L_skip
    ldrh	r0, [r4, #24]
    add	r0, #1
    strh	r0, [r4, #24]
    movs	r0, #22
    ldrsh	r1, [r4, r0]
    movs	r2, #20
    ldrsh	r0, [r4, r2]
    sub	r1, r1, r0
    movs	r2, #24
    ldrsh	r0, [r4, r2]
    mul	r0, r1
    movs	r2, #26
    ldrsh	r1, [r4, r2]
    bl	BiosDiv
    movs	r2, #20
    ldrsh	r1, [r4, r2]
    movs	r2, #0
    add	r1, r0, r1
    add	r3, r4, #0
.L_loop:
    ldmia	r3!, {r0}
    strh	r1, [r0, #0]
    add	r1, #32
    add	r2, #1
    cmp	r2, #3
    bls	.L_loop
    ldrh	r0, [r4, #24]
    ldrh	r1, [r4, #26]
    cmp	r0, r1
    bne	.L_skip
    movs	r0, #0
    strh	r0, [r4, #26]
    strh	r0, [r4, #24]
    strh	r0, [r4, #20]
    strh	r0, [r4, #22]
.L_skip:
    movs	r2, #0
    add	r1, r4, #0
.L_loop_2:
    ldmia	r1!, {r0}
    strh	r5, [r0, #2]
    add	r2, #1
    cmp	r2, #3
    bls	.L_loop_2
    ldrh	r0, [r4, #16]
    add	r0, #2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bhi	.L_skip_2
    add	r5, #8
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r5, #16
.L_skip_3:
    add	r4, r7, #0
    add	r1, r6, #0
    cmp	r1, #6
    bls	.L_loop_3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
