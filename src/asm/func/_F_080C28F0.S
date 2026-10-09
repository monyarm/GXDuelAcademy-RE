.file "_F_080C28F0.S"
.thumb
    sub	r0, #1
    cmp	r0, #6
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
    .word .L_case_6
    .word .L_case_7
.L_case:
    movs	r0, #0
    b	.L_return
.L_case_5:
    movs	r0, #1
    b	.L_return
.L_case_2:
    movs	r0, #2
    b	.L_return
.L_case_3:
    movs	r0, #3
    b	.L_return
.L_case_4:
    movs	r0, #4
    b	.L_return
.L_case_7:
    movs	r0, #5
    b	.L_return
.L_case_6:
    movs	r0, #6
    b	.L_return
.L_skip:
    movs	r0, #28
.L_return:
    bx	lr
