.file "_F_080D6E3C.S"
.thumb
F_080D6E3C:
    push	{r4, lr}
    ldr	r4, =ScreenWork
    movs	r0, #128
    ldrb	r1, [r4, #16]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =DuelPoints - BaseMemoryAddr
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    bl	F_080D7354
.L_skip:
    ldrh	r4, [r4, #18]
    lsl	r0, r4, #20
    lsr	r0, r0, #24
    cmp	r0, #5
    bhi	.L_skip_2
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
.L_case:
    bl	F_080D6ACC
    bl	F_080D6BE4
    b	.L_skip_2
.L_case_2:
    bl	F_080D6ACC
    bl	F_080D6BE4
    movs	r0, #4
    bl	F_080D6C5C
    b	.L_return
.L_case_3:
    movs	r0, #7
    bl	F_080D6B68
    b	.L_skip_2
.L_case_5:
    movs	r0, #0
    movs	r1, #0
    bl	F_080D6CC0
.L_case_4:
    movs	r0, #6
    bl	F_080D6B68
    bl	F_080D6C84
    b	.L_skip_2
.L_case_6:
    bl	F_080D6BA8
.L_skip_2:
    movs	r0, #3
    bl	F_080D6C5C
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
