.file "_F_080B7BE4.S"
.thumb
F_080B7BE4:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r0, =CardListData
    ldr	r1, =CardListData_unk_E18C
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    asr	r0, r2
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =CardListScreen
    ldr	r1, =0x00001821
    add	r4, r0, r1
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #26
    lsr	r0, r0, #28
    cmp	r0, r2
    beq	.L_skip_2
    movs	r1, #15
    add	r0, r2, #0
    and	r0, r1
    lsl	r0, r0, #2
    movs	r1, #61
    neg	r1, r1
    and	r1, r3
    orr	r1, r0
    strb	r1, [r4, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #28
    movs	r0, #3
    bl	F_080AE458
    movs	r0, #0
    bl	F_080E6D88
.L_skip_2:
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
