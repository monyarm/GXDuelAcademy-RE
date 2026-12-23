.file "_F_080B4678.S"
.thumb
F_080B4678:
    push	{lr}
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_1818_0
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #27
    add	r3, r0, #0
    cmp	r1, #11
    bls	.L_skip
    b	.L_case_4
.L_skip:
    lsl	r0, r1, #2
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
    .word .L_case_6
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case
    .word .L_case_4
    .word .L_case
.L_case_2:
    movs	r0, #5
    movs	r1, #0
    b	.L_skip_2
.L_case:
    ldr	r0, =0x0000180D
    add	r2, r3, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =0x0000180E
    add	r1, r3, r2
    ldr	r0, =0xFFFFFE03
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =0x0000180C
    add	r2, r3, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~CardListScreen_unk_180C_11_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #19
    movs	r1, #0
    b	.L_skip_2
    .ltorg
.L_case_3:
    .hword 0x2016
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    ldr	r0, =CardListScreen
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #27
    movs	r0, #21
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    movs	r0, #1
    b	.L_return
    .ltorg
.L_case_5:
    movs	r0, #29
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    ldr	r0, =CardListScreen
    ldr	r2, =0x00001821
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r1, r1, #28
    movs	r0, #3
    b	.L_skip_2
    .ltorg
.L_case_6:
    movs	r0, #32
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    ldr	r0, =CardListScreen
    ldr	r1, =0x00001821
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r1, r1, #28
    movs	r0, #4
.L_skip_2:
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    movs	r0, #1
    bl	PlaySfx
    movs	r0, #1
    b	.L_return
    .ltorg
.L_case_4:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
