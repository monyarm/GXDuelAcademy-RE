.file "getTextColor.S"
.thumb
GetTextColor:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r3, r1, #16
    movs	r4, #31
    movs	r1, #31
    movs	r2, #31
    sub	r0, #1
    cmp	r0, #7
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
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_5
.L_case:
    movs	r4, #31
    movs	r1, #23
    movs	r2, #0
    b	.L_skip
.L_case_2:
    movs	r4, #0
    movs	r1, #31
    b	.L_skip_2
.L_case_3:
    movs	r4, #0
    movs	r1, #31
    b	.L_skip_2
.L_case_4:
    movs	r4, #31
    movs	r1, #1
    movs	r2, #0
    b	.L_skip
.L_case_5:
    movs	r4, #0
    movs	r1, #31
    b	.L_skip_2
.L_case_6:
    movs	r4, #31
    movs	r1, #0
.L_skip_2:
    movs	r2, #31
.L_skip:
    cmp	r3, #0
    beq	.L_skip_3
    lsl	r0, r2, #1
    add	r0, r0, r2
    asr	r0, r0, #2
    movs	r2, #31
    and	r0, r2
    lsl	r3, r0, #10
    lsl	r0, r1, #1
    add	r0, r0, r1
    asr	r0, r0, #2
    and	r0, r2
    lsl	r1, r0, #5
    orr	r1, r3
    lsl	r0, r4, #1
    add	r0, r0, r4
    asr	r0, r0, #2
    and	r0, r2
    orr	r1, r0
    add	r0, r1, #0
    b	.L_return
.L_skip_3:
    lsl	r0, r2, #10
    lsl	r1, r1, #5
    orr	r0, r1
    orr	r0, r4
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
