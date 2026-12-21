.file "_F_080AF788.S"
.thumb
F_080AF788:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    add	r6, r4, #0
    movs	r5, #1
    neg	r5, r5
    ldr	r1, =card_stats
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #1
    blt	.L_skip_3
    cmp	r0, #3
    bgt	.L_skip_3
    add	r0, r4, #0
    bl	IsEffectMonster
    cmp	r0, #0
    beq	.L_skip_3
    movs	r5, #0
.L_loop_2:
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r4, #0
    bl	GetToonClass
    cmp	r0, #0
    beq	.L_skip_5
    movs	r5, #1
    b	.L_skip_4
.L_skip_5:
    add	r0, r4, #0
    bl	IsUnionMonster
    cmp	r0, #0
    beq	.L_skip_6
    movs	r5, #2
    b	.L_skip_4
.L_skip_6:
    add	r0, r6, #0
    bl	IsSpiritMonster
    cmp	r0, #0
    beq	.L_skip_3
    movs	r5, #3
.L_skip_3:
    cmp	r5, #0
    blt	.L_skip
.L_skip_4:
    ldr	r0, =PLTT + 0x100
    lsl	r1, r5, #5
    ldr	r2, =icon_deck_marks_effect_pal
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0x92C0
    lsl	r1, r5, #7
    ldr	r2, =icon_deck_marks_effect
    add	r1, r1, r2
    movs	r2, #128
    bl	LoadDataInWordChuncks
    movs	r3, #0
    ldr	r2, =CardListScreen
    movs	r0, #128
    lsl	r0, r0, #4
    add	r2, r2, r0
    ldr	r0, =0xFFFF8000
    add	r4, r0, #0
    add	r0, r7, #0
    add	r0, #32
    lsl	r1, r7, #1
    add	r1, r1, r2
    lsl	r0, r0, #1
    add	r2, r0, r2
.L_loop:
    add	r0, r3, #0
    add	r0, #150
    orr	r0, r4
    strh	r0, [r1, #0]
    add	r0, r3, #0
    add	r0, #152
    orr	r0, r4
    strh	r0, [r2, #0]
    add	r2, #2
    add	r1, #2
    add	r3, #1
    cmp	r3, #1
    ble	.L_loop
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
