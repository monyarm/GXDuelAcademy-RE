.file "_F_08008ED8.S"
.thumb
F_08008ED8:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    movs	r2, #128
    add	r1, r3, #0
    and	r1, r2
    lsl	r1, r1, #24
    lsr	r4, r1, #31
    movs	r1, #127
    and	r3, r1
    lsr	r2, r0, #24
    movs	r0, #127
    and	r2, r0
    cmp	r3, #15
    bls	.L_skip
    b	.L_case_2
.L_skip:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
.L_case:
    cmp	r4, #0
    bne	.L_skip_2
    add	r1, r2, #2
    movs	r2, #128
    lsl	r2, r2, #2
    b	.L_skip_3
.L_skip_2:
    movs	r0, #6
    sub	r0, r0, r2
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    movs	r2, #192
    lsl	r2, r2, #2
    b	.L_skip_3
.L_case_3:
    cmp	r4, #0
    bne	.L_skip_4
    add	r1, r2, #2
    movs	r2, #128
    lsl	r2, r2, #1
    b	.L_skip_3
.L_skip_4:
    movs	r0, #6
    sub	r0, r0, r2
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    movs	r2, #128
    lsl	r2, r2, #3
.L_skip_3:
    add	r0, r2, #0
    orr	r1, r0
    b	.L_skip_5
.L_case_4:
    ldr	r1, =0x00000307
    cmp	r4, #0
    bne	.L_skip_5
    ldr	r1, =0x00000201
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r1, =0x00000407
    cmp	r4, #0
    bne	.L_skip_5
    ldr	r1, =0x00000101
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldr	r1, =0x00000401
    cmp	r4, #0
    bne	.L_skip_5
    ldr	r1, =0x00000107
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    ldr	r1, =0x00000301
    cmp	r4, #0
    bne	.L_skip_5
    sub	r1, #250
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    movs	r1, #192
    lsl	r1, r1, #2
    cmp	r4, #0
    bne	.L_skip_5
    sub	r1, #248
    b	.L_skip_5
.L_case_9:
    cmp	r4, #0
    bne	.L_skip_6
    add	r1, r2, #0
    b	.L_skip_5
.L_skip_6:
    movs	r1, #160
    lsl	r1, r1, #3
    add	r0, r1, #0
    add	r1, r0, #0
    orr	r1, r2
    b	.L_skip_5
.L_case_2:
    movs	r1, #0
.L_skip_5:
    add	r0, r1, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
