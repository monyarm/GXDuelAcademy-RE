.file "_F_080BE090.S"
.thumb
    push	{lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r0, #22
    cmp	r0, #10
    bhi	.L_skip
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
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
.L_case:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    cmp	r0, #7
    bhi	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_case_2:
    movs	r0, #63
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loop
    b	.L_skip_2
.L_case_3:
    movs	r0, #63
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
.L_skip_2:
    movs	r0, #64
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    b	.L_loop
.L_case_4:
    movs	r0, #15
    b	.L_skip_3
.L_case_5:
    movs	r0, #18
    b	.L_skip_3
.L_case_6:
    movs	r0, #19
    b	.L_skip_3
.L_case_7:
    movs	r0, #20
    b	.L_skip_3
.L_case_8:
    movs	r0, #21
.L_skip_3:
    bl	F_080BDC9C
    lsl	r0, r0, #16
    ldr	r1, =0x03830000
    cmp	r0, r1
    bhi	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .ltorg
