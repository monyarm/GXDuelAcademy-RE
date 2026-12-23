.file "_F_080B3D88.S"
.thumb
F_080B3D88:
    push	{r4, r5, lr}
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_1818_0
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #27
    add	r5, r0, #0
    cmp	r1, #11
    bls	.L_skip
    b	.L_case_2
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
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_2
    .word .L_case_7
.L_case:
    ldr	r0, =CardListQueue
    ldrh	r4, [r0, #0]
    lsl	r1, r4, #21
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r1, r1, #24
    lsr	r0, r0, #24
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_case_2
.L_skip_2:
    ldr	r0, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldr	r2, [r0, #0]
    lsl	r2, r2, #14
    lsr	r2, r2, #20
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r4, =0x00001806
    add	r0, r0, r4
    ldrh	r4, [r0, #0]
    lsr	r0, r4, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r4, r2, r0
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r5
    add	r1, r1, r3
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_3
    ldr	r1, =0x0000180C
    add	r0, r5, r1
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_4
    movs	r0, #13
    cmp	r1, #6
    bne	.L_skip_5
    movs	r0, #8
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #6
.L_skip_5:
    add	r2, r0, #0
    ldr	r1, =0x0000180C
    add	r0, r5, r1
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_6
    movs	r0, #14
    cmp	r1, #6
    bne	.L_skip_7
    movs	r0, #9
    b	.L_skip_7
    .ltorg
.L_skip_6:
    movs	r0, #7
    b	.L_skip_7
.L_skip_3:
    movs	r2, #0
    movs	r0, #1
.L_skip_7:
    cmp	r4, r2
    bhi	.L_skip_8
    movs	r0, #1
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_180C_0
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    sub	r1, r4, r0
    movs	r0, #6
    b	.L_skip_11
.L_case_6:
    movs	r0, #1
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    ldr	r1, =CardListScreen
    ldr	r4, =CardListScreen_unk_180C_0
    add	r1, r1, r4
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
.L_skip_9:
    movs	r0, #3
    bl	PlaySfx
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #2
    bl	PlaySfx
    b	.L_case_2
.L_case_3:
    bl	F_080B22B0
    cmp	r0, #0
    beq	.L_case_2
    ldr	r0, =CardListScreen
    movs	r5, #193
    lsl	r5, r5, #5
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #27
    movs	r0, #20
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r1, =0x000018EC
    add	r0, r5, r1
    ldrh	r4, [r0, #0]
    ldr	r2, =CardListData
    ldr	r5, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r5
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    ldr	r3, =CARD_LIST_HALF_SIZE
    mul	r0, r3
    add	r0, r0, r2
    ldr	r5, =0x000070C0
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    lsr	r1, r1, #28
    mul	r1, r3
    add	r0, r0, r1
    movs	r1, #150
    lsl	r1, r1, #5
    add	r2, r2, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    movs	r1, #36
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_12
    movs	r0, #1
.L_skip_12:
    cmp	r4, r0
    bcc	.L_skip_13
    sub	r1, r4, r0
    movs	r0, #17
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    cmp	r4, #0
    beq	.L_case_2
    movs	r0, #17
    movs	r1, #0
    b	.L_skip_11
.L_case_7:
    ldr	r2, =0x00001822
    add	r0, r5, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r4, r0, #28
    cmp	r4, #0
    beq	.L_case_2
    sub	r1, r4, #1
    movs	r0, #33
.L_skip_11:
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r4, =0x000018E8
    add	r0, r5, r4
    ldrh	r4, [r0, #0]
    cmp	r4, #0
    beq	.L_case_2
    sub	r1, r4, #1
    movs	r0, #14
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
.L_case_2:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
