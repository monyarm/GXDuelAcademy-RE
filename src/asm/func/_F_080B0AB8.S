.file "_F_080B0AB8.S"
.thumb
F_080B0AB8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =CardListData
    ldr	r0, =CardListData + 0xE188
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    add	r1, r0, #0
    ldr	r2, =CARD_LIST_HALF_SIZE
    mov	sl, r2
    mov	r2, sl
    mul	r2, r1
    add	r1, r2, #0
    add	r1, r1, r4
    ldr	r2, =0x000070C0
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    ldr	r6, =CardListScreen
    ldr	r0, =0x00001821
    add	r0, r0, r6
    mov	r9, r0
    movs	r0, #65
    neg	r0, r0
    mov	r1, r9
    ldrb	r1, [r1, #0]
    and	r0, r1
    mov	r2, r9
    strb	r0, [r2, #0]
    ldr	r1, =CardListScreen_unk_1822_0
    add	r0, r6, r1
    movs	r3, #2
    neg	r3, r3
    ldrb	r2, [r0, #0]
    and	r3, r2
    strb	r3, [r0, #0]
    ldr	r0, =CardListScreen_unk_181C_0
    add	r5, r6, r0
    movs	r0, #0
    str	r0, [r5, #0]
    movs	r7, #64
    add	r0, r3, #0
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip
    ldr	r7, =0x00002A02
    str	r7, [r5, #0]
    sub	r1, #2
    add	r2, r6, r1
    movs	r0, #32
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #60
    and	r3, r0
    cmp	r3, #28
    bne	.L_skip_2
    ldr	r0, =0x00002202
    str	r0, [r5, #0]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r2, =CARD_LIST_HALF_SIZE + CardListHalf_unk_70BE_0
    add	r0, r4, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_3
.L_skip_4:
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r0, r7
    str	r0, [r5, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =0x00002038
    str	r1, [r5, #0]
    ldr	r2, =0x0000E189
    add	r0, r4, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r2, r0, #28
    cmp	r2, #3
    beq	.L_skip_5
    cmp	r2, #3
    bgt	.L_skip_6
    cmp	r2, #1
    beq	.L_skip_7
    b	.L_skip_8
    .ltorg
.L_skip_6:
    cmp	r2, #4
    beq	.L_skip_9
    b	.L_skip_8
.L_skip_7:
    movs	r3, #128
    lsl	r3, r3, #1
    orr	r3, r1
    str	r3, [r5, #0]
    ldr	r0, =0x0000E18A
    add	r1, r4, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #56
    beq	.L_skip_10
    orr	r2, r3
    str	r2, [r5, #0]
.L_skip_10:
    mov	r0, r8
    bl	ShouldConfirmActivation
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r0, [r5, #0]
    movs	r1, #128
    lsl	r1, r1, #5
    orr	r0, r1
    str	r0, [r5, #0]
.L_skip_11:
    ldr	r1, =CardListData + 0xE188
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    mov	r1, sl
    mul	r1, r0
    add	r1, r1, r4
    ldr	r2, =0x000070BC
    add	r1, r1, r2
    movs	r0, #15
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    mov	r0, r8
    bl	IsFusionMonster
    cmp	r0, #0
    bne	.L_skip_12
    movs	r0, #64
    mov	r1, r9
    ldrb	r1, [r1, #0]
    orr	r0, r1
    mov	r2, r9
    strb	r0, [r2, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r0, r0, r2
    sub	r1, #8
    add	r0, r0, r1
    movs	r1, #15
    ldrb	r0, [r0, #0]
    and	r1, r0
    add	r4, r2, #0
    ldr	r6, =CardListScreen
    cmp	r1, #1
    bne	.L_skip_8
    ldr	r2, =CardListScreen_unk_181C_0
    add	r0, r6, r2
    ldr	r1, [r0, #0]
    movs	r2, #128
    orr	r1, r2
    str	r1, [r0, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    add	r0, r7, #0
    orr	r0, r1
    b	.L_skip_13
.L_loop:
    movs	r0, #193
    lsl	r0, r0, #5
    add	r1, r6, r0
    movs	r0, #31
    and	r3, r0
    movs	r0, #32
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    orr	r0, r3
    strb	r0, [r1, #0]
    b	.L_skip_14
.L_skip_5:
    mov	r0, r8
    bl	IsFusionMonster
    cmp	r0, #0
    bne	.L_skip_15
    ldr	r0, [r5, #0]
    movs	r1, #1
    orr	r0, r1
    str	r0, [r5, #0]
.L_skip_15:
    ldr	r0, =0x0000E198
    add	r1, r4, r0
    ldr	r2, =0x0000E194
    add	r0, r4, r2
    ldrh	r1, [r1, #0]
    ldrb	r0, [r0, #0]
    cmp	r1, r0
    beq	.L_skip_8
    ldr	r0, [r5, #0]
    ldr	r1, =~CardListScreen_unk_181C_13_MASK
    and	r0, r1
.L_skip_13:
    str	r0, [r5, #0]
.L_skip_8:
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_16
    ldr	r1, =CardListScreen_unk_181C_0
    add	r2, r6, r1
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFFEF8E
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =0x00001821
    add	r1, r6, r2
    movs	r0, #65
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_16:
    ldr	r0, =0x0000E188
    add	r1, r4, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r1, =CardListScreen_unk_181C_0
    add	r0, r6, r1
    ldr	r1, [r0, #0]
    ldr	r2, =~CardListScreen_unk_181C_13_MASK
    and	r1, r2
    str	r1, [r0, #0]
.L_skip_17:
    ldr	r0, =CardListScreen_unk_181C_0
    add	r2, r6, r0
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #27
    ldr	r2, [r2, #0]
    add	r0, r2, #0
    lsr	r0, r1
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_14
    movs	r3, #0
.L_loop_2:
    add	r0, r2, #0
    lsr	r0, r3
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop
    add	r3, #1
    cmp	r3, #15
    ble	.L_loop_2
.L_skip_14:
    ldr	r2, =0x00001821
    add	r1, r6, r2
    ldrb	r3, [r1, #0]
    lsr	r0, r3, #7
    cmp	r0, #1
    bls	.L_skip_3
    movs	r0, #127
    and	r0, r3
    strb	r0, [r1, #0]
.L_skip_3:
    bl	F_080B09DC
    ldr	r0, =CardListScreen
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #27
    movs	r0, #1
    bl	F_080AE458
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
