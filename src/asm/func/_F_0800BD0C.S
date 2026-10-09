.file "_F_0800BD0C.S"
.thumb
    sub	r0, #1
    cmp	r0, #20
    bls	.L_skip
    b	.L_case_18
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
.L_case:
    ldr	r0, =0x0946B708
    b	.L_return
    .ltorg
.L_case_2:
    ldr	r0, =0x0946B714
    b	.L_return
    .ltorg
.L_case_3:
    ldr	r0, =0x0946B754
    b	.L_return
    .ltorg
.L_case_4:
    ldr	r0, =0x0946B76E
    b	.L_return
    .ltorg
.L_case_5:
    ldr	r0, =0x0946B74A
    b	.L_return
    .ltorg
.L_case_6:
    ldr	r0, =0x0946B82A
    b	.L_return
    .ltorg
.L_case_7:
    ldr	r0, =0x0946B850
    b	.L_return
    .ltorg
.L_case_8:
    ldr	r0, =0x0946B87C
    b	.L_return
    .ltorg
.L_case_9:
    ldr	r0, =0x0946B8AA
    b	.L_return
    .ltorg
.L_case_10:
    ldr	r0, =0x0946B9E4
    b	.L_return
    .ltorg
.L_case_11:
    ldr	r0, =0x0946B99E
    b	.L_return
    .ltorg
.L_case_12:
    ldr	r0, =0x0946BA02
    b	.L_return
    .ltorg
.L_case_13:
    ldr	r0, =0x0946B9C0
    b	.L_return
    .ltorg
.L_case_14:
    ldr	r0, =0x0946B93A
    b	.L_return
    .ltorg
.L_case_15:
    ldr	r0, =0x0946B91E
    b	.L_return
    .ltorg
.L_case_16:
    ldr	r0, =0x0946B8BE
    b	.L_return
    .ltorg
.L_case_17:
    ldr	r0, =0x0946BA26
    b	.L_return
    .ltorg
.L_case_19:
    ldr	r0, =0x0946B8D6
    b	.L_return
    .ltorg
.L_case_20:
    ldr	r0, =0x0946B8EE
    b	.L_return
    .ltorg
.L_case_21:
    ldr	r0, =0x0946B90A
    b	.L_return
    .ltorg
.L_case_18:
    movs	r0, #0
.L_return:
    bx	lr
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
