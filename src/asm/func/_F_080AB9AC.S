.file "_F_080AB9AC.S"
.thumb
F_080AB9AC:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    ldr	r7, =CardListData
    ldr	r1, =0x0000E18A
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    bl	ClearSavedDeck
    movs	r0, #0
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	SortCardListByKey
    movs	r2, #0
    movs	r3, #150
    lsl	r3, r3, #5
    add	r0, r7, r3
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_2:
    lsl	r1, r2, #1
    ldr	r3, =CardListHalf_unk_12E8
    add	r0, r7, r3
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #2
    add	r5, r7, r0
    movs	r4, #0
    ldr	r1, [r5, #0]
    lsl	r0, r1, #13
    lsr	r0, r0, #24
    add	r6, r2, #1
    cmp	r4, r0
    bge	.L_skip_2
    ldr	r2, =CardListData + 0xE18A
.L_loop:
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #25
    lsr	r0, r0, #28
    lsl	r1, r1, #21
    lsr	r1, r1, #21
    str	r2, [sp, #0]
    bl	AddCardToMainDeck
    add	r4, #1
    ldr	r1, [r5, #0]
    lsl	r0, r1, #13
    lsr	r0, r0, #24
    ldr	r2, [sp, #0]
    cmp	r4, r0
    blt	.L_loop
.L_skip_2:
    add	r2, r6, #0
    movs	r1, #150
    lsl	r1, r1, #5
    add	r0, r7, r1
.L_skip:
    ldrh	r0, [r0, #0]
    cmp	r2, r0
    blt	.L_loop_2
    ldr	r7, =CardListData + 0x70C4
    movs	r0, #1
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	SortCardListByKey
    movs	r2, #0
    movs	r3, #150
    lsl	r3, r3, #5
    add	r0, r7, r3
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_4:
    lsl	r1, r2, #1
    ldr	r3, =0x000012E8
    add	r0, r7, r3
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #2
    add	r5, r7, r0
    movs	r4, #0
    ldr	r1, [r5, #0]
    lsl	r0, r1, #13
    lsr	r0, r0, #24
    add	r6, r2, #1
    cmp	r4, r0
    bge	.L_skip_4
    ldr	r2, =CardListData + 0xE18A
.L_loop_3:
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #25
    lsr	r0, r0, #28
    lsl	r1, r1, #21
    lsr	r1, r1, #21
    str	r2, [sp, #0]
    bl	AddCardToSideDeck
    add	r4, #1
    ldr	r1, [r5, #0]
    lsl	r0, r1, #13
    lsr	r0, r0, #24
    ldr	r2, [sp, #0]
    cmp	r4, r0
    blt	.L_loop_3
.L_skip_4:
    add	r2, r6, #0
    movs	r1, #150
    lsl	r1, r1, #5
    add	r0, r7, r1
.L_skip_3:
    ldrh	r0, [r0, #0]
    cmp	r2, r0
    blt	.L_loop_4
    bl	UpdateHeadChecksum
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
