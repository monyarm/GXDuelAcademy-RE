.file "_F_080EB584.S"
.thumb
    sub	r0, #1
    cmp	r0, #34
    bls	.L_skip
    b	.L_case_22
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
    .word .L_case_15
    .word .L_case_16
    .word .L_case_17
    .word .L_case_18
    .word .L_case_19
    .word .L_case_20
    .word .L_case_21
    .word .L_case_22
    .word .L_case_23
    .word .L_case_24
    .word .L_case_22
    .word .L_case_22
    .word .L_case_22
    .word .L_case_22
    .word .L_case_22
    .word .L_case_22
    .word .L_case_25
    .word .L_case_26
    .word .L_case_27
    .word .L_case_22
    .word .L_case_28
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
.L_case_8:
    movs	r0, #7
    b	.L_return
.L_case_9:
    movs	r0, #8
    b	.L_return
.L_case_12:
    movs	r0, #9
    b	.L_return
.L_case_13:
    movs	r0, #10
    b	.L_return
.L_case_27:
    movs	r0, #11
    b	.L_return
.L_case_26:
    movs	r0, #12
    b	.L_return
.L_case_10:
    movs	r0, #13
    b	.L_return
.L_case_11:
    movs	r0, #14
    b	.L_return
.L_case_25:
    movs	r0, #15
    b	.L_return
.L_case_28:
    movs	r0, #16
    b	.L_return
.L_case_23:
    movs	r0, #17
    b	.L_return
.L_case_24:
    movs	r0, #18
    b	.L_return
.L_case_17:
    movs	r0, #19
    b	.L_return
.L_case_18:
    movs	r0, #20
    b	.L_return
.L_case_16:
    movs	r0, #21
    b	.L_return
.L_case_14:
    movs	r0, #22
    b	.L_return
.L_case_15:
    movs	r0, #23
    b	.L_return
.L_case_19:
    movs	r0, #24
    b	.L_return
.L_case_20:
    movs	r0, #25
    b	.L_return
.L_case_21:
    movs	r0, #26
    b	.L_return
.L_case_22:
    movs	r0, #28
.L_return:
    bx	lr
