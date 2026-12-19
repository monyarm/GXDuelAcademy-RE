.file "_F_080BDD80.S"
.thumb
F_080BDD80:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =WeekDay - BaseMemoryAddr
    add	r4, r4, r0
    movs	r0, #1
    movs	r1, #6
    bl	F_080CE7A0
.L_loop:
    sub	r0, #5
    ldr	r1, [r4, #0]
    cmp	r1, r0
    bcs	.L_case
    cmp	r5, #10
    bhi	.L_skip
    lsl	r0, r5, #2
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
.L_case_2:
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =WeekDay - BaseMemoryAddr
    add	r4, r4, r0
    movs	r0, #0
    movs	r1, #10
    b	.L_skip_2
    .ltorg
.L_case_3:
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =WeekDay - BaseMemoryAddr
    add	r4, r4, r0
    movs	r0, #0
    movs	r1, #11
    b	.L_skip_2
    .ltorg
.L_case_4:
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =WeekDay - BaseMemoryAddr
    add	r4, r4, r0
    movs	r0, #1
    movs	r1, #1
    b	.L_skip_2
    .ltorg
.L_case_5:
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =WeekDay - BaseMemoryAddr
    add	r4, r4, r0
    movs	r0, #1
    movs	r1, #2
    b	.L_skip_2
    .ltorg
.L_case_6:
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =WeekDay - BaseMemoryAddr
    add	r4, r4, r0
    movs	r0, #1
    movs	r1, #3
    b	.L_skip_2
    .ltorg
.L_case_7:
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =WeekDay - BaseMemoryAddr
    add	r4, r4, r0
    movs	r0, #1
    movs	r1, #4
    b	.L_skip_2
    .ltorg
.L_case_8:
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =WeekDay - BaseMemoryAddr
    add	r4, r4, r0
    movs	r0, #1
    movs	r1, #5
.L_skip_2:
    bl	F_080CE7A0
    sub	r0, #5
    ldr	r1, [r4, #0]
    cmp	r1, r0
    bcc	.L_skip
.L_case:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
