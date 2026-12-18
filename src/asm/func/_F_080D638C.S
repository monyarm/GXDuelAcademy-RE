.file "_F_080D638C.S"
.thumb
F_080D638C:
    push	{r4, r5, lr}
    movs	r2, #0
    movs	r4, #0
    movs	r5, #0
    ldr	r0, =ScreenWork
    ldrh	r0, [r0, #18]
    lsl	r0, r0, #20
    lsr	r0, r0, #24
    cmp	r0, #5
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
    .word .L_case_2
    .word .L_case_3
    .word .L_case_3
    .word .L_case_4
.L_case:
    movs	r2, #2
    movs	r4, #6
    b	.L_skip
.L_case_2:
    movs	r2, #2
    b	.L_skip_2
.L_case_3:
    movs	r4, #4
    movs	r5, #4
    b	.L_skip
.L_case_4:
    movs	r4, #2
.L_skip:
    cmp	r2, #0
    beq	.L_skip_3
.L_skip_2:
    add	r0, r2, #0
    bl	F_080D62F0
.L_skip_3:
    cmp	r4, #0
    beq	.L_skip_4
    add	r0, r4, #0
    bl	F_080D62A0
.L_skip_4:
    cmp	r5, #0
    beq	.L_return
    add	r0, r5, #0
    bl	F_080D633C
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
