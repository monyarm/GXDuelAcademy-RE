.file "_F_08086008.S"
.thumb
F_08086008:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r5, =CardListData
    bl	F_08085F1C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r1, #150
    lsl	r1, r1, #5
    add	r0, r5, r1
    movs	r1, #20
    bl	FastClearMemory
    movs	r4, #0
    ldr	r1, =CardListHalf_unk_70BE_0
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bge	.L_return
.L_loop:
    lsl	r0, r4, #2
    ldr	r1, =CardListData
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    lsl	r0, r2, #13
    lsr	r1, r0, #24
    movs	r0, #127
    and	r0, r1
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_2
    lsl	r2, r4, #16
    lsr	r2, r2, #16
    add	r0, r5, #0
    bl	F_08085F34
    b	.L_skip_3
    .ltorg
.L_skip_2:
    lsl	r1, r2, #21
    lsr	r1, r1, #21
    add	r0, r5, #0
    add	r2, r4, #0
    bl	F_080AA648
.L_skip_3:
    add	r4, #1
    ldr	r1, =CardListHalf_unk_70BE_0
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    blt	.L_loop
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r1, #150
    lsl	r1, r1, #5
    add	r0, r5, r1
    movs	r1, #20
    bl	FastClearMemory
    movs	r4, #0
    b	.L_skip_4
.L_loop_2:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	GetCardListCard
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r5, #0
    add	r2, r4, #0
    bl	F_080AA7C8
    add	r4, #1
.L_skip_4:
    ldr	r1, =CardListHalf_unk_70BE_0
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    blt	.L_loop_2
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
