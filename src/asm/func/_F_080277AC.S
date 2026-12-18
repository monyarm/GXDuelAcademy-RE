.file "_F_080277AC.S"
.thumb
F_080277AC:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r3, #1
    sub	r1, r3, r1
    movs	r0, #1
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    ldrh	r2, [r5, #0]
    movs	r1, #255
    lsl	r1, r1, #1
    add	r0, r1, #0
    and	r0, r2
    cmp	r0, r1
    beq	.L_skip
    lsl	r2, r2, #23
    lsr	r1, r2, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    sub	r0, r3, r0
    and	r0, r3
    lsl	r0, r0, #7
    add	r2, r1, #0
    movs	r1, #127
    and	r1, r2
    orr	r0, r1
    b	.L_skip_2
.L_skip:
    movs	r0, #255
.L_skip_2:
    lsl	r0, r0, #1
    ldr	r1, =0xFFFFFE01
    ldrh	r2, [r5, #0]
    and	r1, r2
    orr	r1, r0
    strh	r1, [r5, #0]
    ldr	r0, [r5, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    sub	r0, #6
    cmp	r0, #15
    bhi	.L_skip_3
    lsl	r0, r0, #2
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
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_3
    .word .L_case_4
.L_case:
    ldrh	r2, [r5, #4]
    cmp	r2, #255
    beq	.L_skip_4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #1
    eor	r0, r1
    lsl	r0, r0, #7
    movs	r1, #127
    and	r1, r2
    orr	r0, r1
    b	.L_skip_5
.L_skip_4:
    movs	r0, #255
.L_skip_5:
    strh	r0, [r5, #4]
    ldrh	r2, [r5, #6]
    cmp	r2, #255
    beq	.L_skip_6
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #1
    eor	r0, r1
    lsl	r0, r0, #7
    movs	r1, #127
    and	r1, r2
    orr	r0, r1
    b	.L_skip_7
.L_skip_6:
    movs	r0, #255
    b	.L_skip_7
.L_case_2:
    ldrh	r0, [r5, #4]
    bl	F_0802775C
    strh	r0, [r5, #4]
    ldrh	r0, [r5, #6]
    bl	F_0802775C
    b	.L_skip_7
.L_case_4:
    movs	r1, #1
    movs	r0, #1
    ldrh	r2, [r5, #6]
    and	r0, r2
    sub	r1, r1, r0
    strh	r1, [r5, #6]
    b	.L_skip_3
.L_case_3:
    ldrb	r3, [r5, #6]
    ldrh	r0, [r5, #6]
    lsr	r2, r0, #8
    cmp	r3, #255
    beq	.L_skip_8
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    movs	r1, #1
    eor	r0, r1
    lsl	r1, r0, #7
    movs	r0, #127
    and	r0, r3
    orr	r1, r0
    b	.L_skip_9
.L_skip_8:
    movs	r1, #255
.L_skip_9:
    add	r3, r1, #0
    cmp	r2, #255
    beq	.L_skip_10
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    movs	r1, #1
    eor	r0, r1
    lsl	r1, r0, #7
    movs	r0, #127
    and	r2, r0
    orr	r1, r2
    b	.L_skip_11
.L_skip_10:
    movs	r1, #255
.L_skip_11:
    lsl	r0, r1, #8
    orr	r0, r3
.L_skip_7:
    strh	r0, [r5, #6]
.L_skip_3:
    ldrb	r1, [r5, #8]
    lsl	r0, r1, #28
    movs	r3, #0
    cmp	r0, #0
    beq	.L_return
    movs	r6, #1
.L_loop:
    add	r0, r5, #0
    add	r0, #9
    add	r4, r0, r3
    ldrb	r2, [r4, #0]
    add	r0, r2, #0
    cmp	r0, #255
    beq	.L_skip_12
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    sub	r0, r6, r0
    and	r0, r6
    lsl	r0, r0, #7
    movs	r1, #127
    and	r1, r2
    orr	r0, r1
    b	.L_skip_13
.L_skip_12:
    movs	r0, #255
.L_skip_13:
    strb	r0, [r4, #0]
    add	r3, #1
    ldrb	r2, [r5, #8]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    cmp	r3, r0
    blt	.L_loop
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
