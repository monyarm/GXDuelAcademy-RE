.file "_F_080CA50C.S"
.thumb
F_080CA50C:
    push	{lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    movs	r1, #0
    cmp	r2, #14
    bhi	.L_skip
    lsl	r0, r2, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
.L_case:
    add	r1, r2, #0
    b	.L_skip
.L_case_2:
    movs	r1, #12
    b	.L_skip
.L_case_3:
    movs	r1, #13
    b	.L_skip
.L_case_4:
    movs	r1, #14
    b	.L_skip
.L_case_5:
    movs	r1, #15
    b	.L_skip
.L_case_6:
    movs	r1, #17
    b	.L_skip
.L_case_7:
    movs	r0, #10
    bl	GetFlag
    lsl	r0, r0, #16
    movs	r1, #20
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #19
    b	.L_skip
.L_case_8:
    movs	r1, #21
.L_skip:
    add	r0, r1, #0
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldrh	r0, [r0, #0]
    ldrh	r1, [r1, #0]
    sub	r0, r0, r1
    bx	lr
    ldrh	r1, [r1, #4]
    ldrh	r0, [r0, #4]
    sub	r0, r1, r0
    bx	lr
    ldrh	r1, [r1, #0]
    ldrh	r0, [r0, #0]
    sub	r0, r1, r0
    bx	lr
