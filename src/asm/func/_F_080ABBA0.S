.file "_F_080ABBA0.S"
.thumb
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r3, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    sub	r0, #1
    cmp	r0, #4
    bhi	.L_skip
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    cmp	r3, r2
    bne	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_return
.L_case_2:
    cmp	r3, r2
    bcs	.L_skip
    b	.L_loop
.L_case_3:
    cmp	r3, r2
    bls	.L_skip
    b	.L_loop
.L_case_4:
    cmp	r3, r2
    bhi	.L_skip
    b	.L_loop
.L_case_5:
    cmp	r3, r2
    bcs	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
