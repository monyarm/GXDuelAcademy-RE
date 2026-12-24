.file "memcpy.S"
.thumb
@ stays asm: newlib memcpy
memcpy:
    push	{r4, r5, lr}
    add	r5, r0, #0
    add	r4, r5, #0
    add	r3, r1, #0
    cmp	r2, #15
    bls	.L_skip
    add	r0, r3, #0
    orr	r0, r5
    movs	r1, #3
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r1, r5, #0
.L_loop:
    ldmia	r3!, {r0}
    stmia	r1!, {r0}
    ldmia	r3!, {r0}
    stmia	r1!, {r0}
    ldmia	r3!, {r0}
    stmia	r1!, {r0}
    ldmia	r3!, {r0}
    stmia	r1!, {r0}
    sub	r2, #16
    cmp	r2, #15
    bhi	.L_loop
    cmp	r2, #3
    bls	.L_skip_2
.L_loop_2:
    ldmia	r3!, {r0}
    stmia	r1!, {r0}
    sub	r2, #4
    cmp	r2, #3
    bhi	.L_loop_2
.L_skip_2:
    add	r4, r1, #0
.L_skip:
    sub	r2, #1
    movs	r0, #1
    neg	r0, r0
    cmp	r2, r0
    beq	.L_skip_3
    add	r1, r0, #0
.L_loop_3:
    ldrb	r0, [r3, #0]
    strb	r0, [r4, #0]
    add	r3, #1
    add	r4, #1
    sub	r2, #1
    cmp	r2, r1
    bne	.L_loop_3
.L_skip_3:
    add	r0, r5, #0
    pop	{r4, r5, pc}
    .hword 0x0000
.ifndef REGION_JP
    .hword 0x0000
    .hword 0x0000   @ pad to 4-byte boundary
.endif
