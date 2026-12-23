.file "initEffectDialogue.S"
.thumb
InitEffectDialogue:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r2, #0
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r3, r3, #16
    mov	r8, r3
    lsr	r5, r3, #16
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =CardListScreen
    ldr	r1, =0x00001908
    bl	FastClearMemory
    ldr	r4, =CardListParams
    add	r0, r4, #0
    movs	r1, #48
    bl	FastClearMemory
    ldr	r0, =0x000003FF
    and	r0, r6
    lsl	r0, r0, #11
    ldr	r1, [r4, #0]
    ldr	r2, =~CardListParams_required_count_MASK
    and	r1, r2
    orr	r1, r0
    str	r1, [r4, #0]
    str	r7, [r4, #4]
    cmp	r7, #0
    bne	.L_skip_2
    and	r1, r2
    str	r1, [r4, #0]
.L_skip_2:
    bl	F_08085234
    ldr	r0, =0x000007FF
    and	r5, r0
    ldr	r0, =~CardListParams_unk_8_0_MASK
    ldrh	r1, [r4, #8]
    and	r0, r1
    orr	r0, r5
    strh	r0, [r4, #8]
    mov	r0, r8
    lsr	r2, r0, #27
    lsl	r2, r2, #12
    ldr	r0, [r4, #8]
    ldr	r1, =~CardListParams_unk_8_12_MASK
    and	r0, r1
    orr	r0, r2
    str	r0, [r4, #8]
    movs	r0, #0
    bl	SortCardList
    ldr	r0, =CardListData
    movs	r2, #10
    ldr	r1, =CardListHalf_unk_70A8
    add	r0, r0, r1
    movs	r1, #9
.L_loop:
    strh	r2, [r0, #0]
    add	r0, #2
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
.L_skip:
    ldr	r0, =CardListQueue
    movs	r1, #8
    bl	FastClearMemory
    ldr	r1, =DuelState
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #31]
    and	r0, r2
    strb	r0, [r1, #31]
    ldr	r3, =CardListData
    ldr	r0, =0x0000E189
    add	r2, r3, r0
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #40
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =CardListHalf_unk_70BC_0
    add	r4, r3, r2
    movs	r1, #16
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    movs	r2, #4
    orr	r0, r2
    strb	r0, [r4, #0]
    ldr	r0, =CARD_LIST_HALF_SIZE + CardListHalf_unk_70BC_0
    add	r3, r3, r0
    ldrb	r2, [r3, #0]
    and	r1, r2
    movs	r0, #5
    orr	r1, r0
    strb	r1, [r3, #0]
    ldr	r4, =CardListScreen
    ldr	r0, =CardListScreen_draw_entry
    add	r1, r4, r0
    ldr	r0, =DrawListEntryName+1
    str	r0, [r1, #0]
    ldr	r2, =CardListScreen_unk_1814
    add	r1, r4, r2
    ldr	r0, =F_080B2F24+1
    str	r0, [r1, #0]
    ldr	r1, =CardListParams
    ldr	r0, =0x00000FFF
    ldrh	r1, [r1, #8]
    and	r0, r1
    cmp	r0, #7
    bne	.L_skip_3
    movs	r0, #5
    bl	F_080B8B58
    ldr	r0, =CardListScreen_unk_180C_0
    add	r1, r4, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =CardListScreen_unk_1818_0
    add	r1, r4, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #4
    bl	F_080B8B58
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r4, r1
    movs	r1, #63
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #2
    orr	r1, r2
    strb	r1, [r0, #0]
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
