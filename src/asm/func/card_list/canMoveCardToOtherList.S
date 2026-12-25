.file "canMoveCardToOtherList.S"
.thumb
CanMoveCardToOtherList:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    lsl	r2, r2, #16
    lsr	r6, r2, #16
    add	r0, r4, #1
    movs	r1, #1
    and	r0, r1
    add	r1, r6, #0
    bl	GetCardLocationInList
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =CardListData
    ldr	r1, =0x0000E189
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #3
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r4, #1
    bne	.L_skip_4
    movs	r0, #1
    add	r1, r6, #0
    bl	GetCardLocationInList
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r0, #0
    add	r1, r6, #0
    bl	GetCardLocationInList
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    add	r0, r6, #0
    bl	CountSameNameCards
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    cmp	r4, r5
    bls	.L_skip
    movs	r4, #0
    cmp	r4, r7
    bge	.L_skip_5
.L_loop:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	GetNthSameNameCard
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	GetCardLocationInList
    add	r0, r5, r0
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r4, #1
    cmp	r4, r7
    blt	.L_loop
.L_skip_5:
    cmp	r5, #2
    bhi	.L_skip
    add	r0, r6, #0
    bl	IsFusionMonster
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =CardListData
    ldr	r2, =CardListData_unk_E194
    add	r1, r0, r2
    ldr	r3, =CardListData_unk_E196
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    ldrb	r1, [r1, #0]
    add	r0, r0, r1
    cmp	r0, #98
    bgt	.L_skip
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r2, =CardListData
    ldr	r1, =CardListData_unk_E194
    add	r0, r2, r1
    ldr	r3, =CardListData_unk_E196
    add	r1, r2, r3
    ldrb	r1, [r1, #0]
    ldrb	r0, [r0, #0]
    add	r0, r1, r0
    cmp	r0, #98
    bgt	.L_skip
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =CardListData_unk_E195
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #14
    bls	.L_skip_4
.L_skip:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_3:
    add	r0, r6, #0
    bl	IsFusionMonster
    cmp	r0, #0
    bne	.L_skip
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
