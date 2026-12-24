.file "_F_080B4200.S"
.thumb
F_080B4200:
    push	{r4, r5, lr}
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_1818_0
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #27
    add	r4, r0, #0
    cmp	r1, #9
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
    .word .L_case_7
.L_case_2:
    ldr	r2, =CardListData
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r0, r0, r2
    sub	r1, #4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip_2
    sub	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    b	.L_skip_3
    .ltorg
.L_skip_2:
    bl	HasFusionGroups
    movs	r1, #9
    cmp	r0, #0
    beq	.L_skip_3
    movs	r1, #6
.L_skip_3:
    movs	r0, #2
    b	.L_skip_4
.L_case:
    ldr	r0, =CardListQueue
    ldrh	r2, [r0, #0]
    lsl	r1, r2, #21
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r1, r1, #24
    lsr	r0, r0, #24
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_case_4
.L_skip_5:
    ldr	r1, =CardListData
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r0, r1, r3
    ldr	r0, [r0, #0]
    lsl	r2, r0, #13
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    add	r5, r1, #0
    cmp	r0, #0
    bge	.L_case_7
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r1, =0x00001806
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r2, r0, #24
    add	r3, #8
    add	r0, r4, r3
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_6
    cmp	r1, #6
    bne	.L_skip_7
    add	r0, r2, #0
    movs	r1, #9
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    add	r0, r2, #0
    movs	r1, #14
    b	.L_skip_8
.L_skip_6:
    add	r0, r2, #0
    movs	r1, #7
.L_skip_8:
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r1, =0x0000E188
    add	r0, r5, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    lsl	r2, r2, #14
    lsr	r2, r2, #20
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r4
    ldr	r0, =0x00001806
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    lsr	r0, r1, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r1, r2, r0
    cmp	r3, #0
    beq	.L_case_7
    sub	r1, #1
    movs	r0, #6
    b	.L_skip_4
    .ltorg
.L_case_7:
    ldr	r2, =CardListData
    ldr	r1, =0x0000E189
    add	r0, r2, r1
    movs	r1, #120
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #8
    beq	.L_skip_9
    cmp	r1, #24
    bne	.L_case_4
.L_skip_9:
    ldr	r3, =0x0000180C
    add	r0, r4, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_10
    cmp	r0, #2
    bne	.L_case_4
    movs	r0, #9
    movs	r1, #0
    b	.L_skip_4
    .ltorg
.L_skip_10:
    ldr	r1, =CardListData_unk_E188_0
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_11
    movs	r0, #7
    movs	r1, #0
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r0, #8
    movs	r1, #0
    b	.L_skip_4
.L_case_3:
    bl	F_080B21F4
    add	r1, r0, #0
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    ldr	r0, =CardListScreen
    ldr	r2, =0x00001821
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #7
    lsl	r0, r0, #8
    orr	r1, r0
    movs	r0, #20
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    bl	F_080B19D0
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r0, #31
.L_skip_4:
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    b	.L_case_4
.L_case_5:
    bl	GetPreviousSortOrder
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r0, #28
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
.L_case_4:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
