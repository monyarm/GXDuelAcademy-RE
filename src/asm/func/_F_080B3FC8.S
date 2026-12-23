.file "_F_080B3FC8.S"
.thumb
F_080B3FC8:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_1818_0
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #27
    mov	ip, r0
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
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_4
    .word .L_case_4
    .word .L_case_7
.L_case_2:
    movs	r0, #5
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    movs	r0, #1
    bl	PlaySfx
    b	.L_case_4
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
    b	.L_case_4
.L_skip_2:
    ldr	r3, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r3, r1
    ldr	r2, [r0, #0]
    lsl	r2, r2, #13
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r0, ip
    ldr	r5, =0x00001804
    add	r0, r0, r5
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r0, ip
    ldr	r4, =0x00001806
    add	r0, r0, r4
    ldrh	r4, [r0, #0]
    lsr	r0, r4, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r6, r1, r0
    lsr	r0, r2, #28
    ldr	r4, =CARD_LIST_HALF_SIZE
    mul	r0, r4
    add	r0, r0, r3
    ldr	r1, =0x000070C0
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    lsr	r1, r2, #28
    mul	r1, r4
    add	r0, r0, r1
    movs	r4, #150
    lsl	r4, r4, #5
    add	r3, r3, r4
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsr	r2, r2, #28
    lsl	r2, r2, #2
    add	r2, ip
    add	r2, r2, r5
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #26
    cmp	r0, #0
    bge	.L_skip_3
    ldr	r0, =CardListScreen_unk_180C_0
    add	r0, ip
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #2
    beq	.L_skip_4
    movs	r1, #14
    cmp	r2, #6
    bne	.L_skip_5
    movs	r1, #9
    b	.L_skip_5
    .ltorg
.L_skip_4:
    movs	r1, #7
.L_skip_5:
    add	r5, r1, #0
    add	r0, r6, #0
    bl	__udivsi3
    add	r4, r0, #0
    add	r0, r7, #0
    add	r1, r5, #0
    bl	__udivsi3
    lsl	r4, r4, #16
    lsl	r0, r0, #16
    cmp	r4, r0
    beq	.L_case_4
    b	.L_skip_6
.L_skip_3:
    movs	r5, #1
.L_skip_6:
    add	r1, r6, r5
    cmp	r1, r7
    bgt	.L_case_4
    movs	r0, #6
    b	.L_skip_7
.L_case_3:
    bl	F_080B22E8
    cmp	r0, #0
    beq	.L_case_4
    ldr	r0, =CardListScreen
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #27
    movs	r2, #128
    lsl	r2, r2, #1
    add	r0, r2, #0
    orr	r1, r0
    movs	r0, #20
    b	.L_skip_7
    .ltorg
.L_case_6:
    ldr	r0, =CardListScreen_unk_18EC
    add	r0, ip
    ldrh	r6, [r0, #0]
    ldr	r2, =CardListData
    ldr	r4, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r4
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    ldr	r3, =CARD_LIST_HALF_SIZE
    mul	r0, r3
    add	r0, r0, r2
    ldr	r4, =0x000070C0
    add	r0, r0, r4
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
    ldrh	r7, [r0, #0]
    add	r0, r7, #0
    movs	r1, #36
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #0
    bne	.L_skip_8
    movs	r5, #1
.L_skip_8:
    sub	r0, r7, r5
    cmp	r6, r0
    bge	.L_skip_9
    add	r1, r6, r5
    movs	r0, #17
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    sub	r1, r7, #1
    cmp	r6, r1
    bge	.L_case_4
    movs	r0, #17
    b	.L_skip_7
.L_case_7:
    ldr	r0, =CardListScreen_related_shown
    add	r0, ip
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r6, r0, #28
    cmp	r6, #6
    bhi	.L_case_4
    add	r1, r6, #1
    movs	r0, #33
.L_skip_7:
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    b	.L_case_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =CardListScreen_unk_18E8
    add	r0, ip
    ldrh	r6, [r0, #0]
    add	r1, r6, #0
    add	r1, #12
    ldr	r0, =CardListScreen_unk_18E6
    add	r0, ip
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bge	.L_case_4
    add	r1, r6, #1
    movs	r0, #14
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
.L_case_4:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
