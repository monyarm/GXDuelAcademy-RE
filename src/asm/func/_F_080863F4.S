.file "_F_080863F4.S"
.thumb
F_080863F4:
    push	{r4, r5, lr}
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_1818_0
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    sub	r0, #1
    add	r2, r1, #0
    cmp	r0, #7
    bhi	.L_case_3
    lsl	r0, r0, #2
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
    .word .L_case_3
    .word .L_case_3
    .word .L_case_5
    .word .L_case_6
.L_case:
    bl	F_080B8AA4
    b	.L_case_3
.L_case_2:
    bl	F_080B0FB4
    b	.L_case_3
.L_case_4:
    bl	DrawOpenSortBox
    b	.L_case_3
.L_case_6:
    ldr	r3, =0x000018EC
    add	r0, r2, r3
    ldrh	r0, [r0, #0]
    ldr	r3, =CardListData
    ldr	r5, =2 * CARD_LIST_HALF_SIZE
    add	r1, r3, r5
    ldr	r2, [r1, #0]
    lsl	r2, r2, #13
    lsr	r1, r2, #28
    ldr	r4, =CARD_LIST_HALF_SIZE
    mul	r1, r4
    add	r1, r1, r3
    ldr	r5, =0x000070C0
    add	r1, r1, r5
    ldr	r1, [r1, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    lsl	r1, r1, #1
    lsr	r2, r2, #28
    mul	r2, r4
    add	r1, r1, r2
    movs	r2, #150
    lsl	r2, r2, #5
    add	r3, r3, r2
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    bl	DrawListScrollPointer
    b	.L_case_3
    .ltorg
.L_case_5:
    ldr	r3, =0x000018E4
    add	r1, r2, r3
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_case_3
    bl	F_080B6710
.L_case_3:
    ldr	r1, =CardListParams
    ldr	r0, =0x00000FFF
    ldrh	r1, [r1, #8]
    and	r0, r1
    cmp	r0, #7
    bne	.L_skip
    ldr	r0, =CardListScreen
    ldr	r5, =CardListScreen_unk_1818_0
    add	r1, r0, r5
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #27
    add	r2, r0, #0
    cmp	r1, #2
    beq	.L_skip_2
    cmp	r1, #2
    bgt	.L_skip_3
    cmp	r1, #0
    beq	.L_skip_2
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r1, #5
    bgt	.L_skip
    cmp	r1, #4
    blt	.L_skip
.L_skip_2:
    ldr	r0, =0x000018EE
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =0x00001804
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    ldr	r3, =0x00001806
    add	r1, r2, r3
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #22
    lsr	r1, r1, #24
    ldr	r2, =CardListData
    ldr	r5, =CardListHalf_count
    add	r2, r2, r5
    ldrh	r2, [r2, #0]
    bl	F_08086374
.L_skip:
    ldr	r0, =Duelist
    ldrh	r0, [r0, #4]
    bl	F_080861E8
    bl	F_080B93F4
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
