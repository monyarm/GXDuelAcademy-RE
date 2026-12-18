.file "_F_0809A108.S"
.thumb
F_0809A108:
    movs	r2, #0
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x0000384C
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    sub	r0, #1
    cmp	r0, #24
    bhi	.L_skip_2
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
    .word .L_case_5
    .word .L_case_4
    .word .L_case_4
    .word .L_case
    .word .L_case_6
    .word .L_case_6
    .word .L_case
    .word .L_case_6
    .word .L_case_6
    .word .L_case
    .word .L_case_7
    .word .L_case_7
    .word .L_case
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
.L_case_2:
    movs	r2, #1
    b	.L_skip_2
.L_case_3:
    movs	r2, #2
    b	.L_skip_2
.L_case_4:
    movs	r2, #3
    b	.L_skip_2
.L_case_5:
    movs	r2, #4
    b	.L_skip_2
.L_case_6:
    movs	r2, #5
    b	.L_skip_2
.L_case_7:
    movs	r2, #6
    b	.L_skip_2
.L_case_8:
    movs	r2, #7
    b	.L_skip_2
.L_case_9:
    movs	r2, #8
    b	.L_skip_2
.L_case_10:
    movs	r2, #9
    b	.L_skip_2
.L_case_11:
    movs	r2, #10
    b	.L_skip_2
.L_case:
    movs	r2, #11
.L_skip_2:
    add	r0, r2, #0
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
