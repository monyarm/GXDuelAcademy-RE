.file "_F_080BE260.S"
.thumb
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	F_080BDD4C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #4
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
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    add	r0, r4, #0
    bl	F_080BDD80
    b	.L_skip_2
.L_case_2:
    add	r0, r4, #0
    bl	F_080BDE88
    b	.L_skip_2
.L_case_3:
    add	r0, r4, #0
    bl	F_080BE090
    b	.L_skip_2
.L_case_4:
    add	r0, r4, #0
    bl	F_080BE144
.L_skip_2:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_case_5:
    movs	r0, #0
    bl	GetCardCollectionCount
    add	r1, r0, #0
    lsl	r0, r1, #5
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    lsl	r0, r0, #3
    ldr	r1, =card_total_number
    ldrh	r1, [r1, #0]
    bl	F_080F240C
    lsl	r0, r0, #16
    ldr	r1, =0x03830000
    cmp	r0, r1
    bls	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
