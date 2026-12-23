.file "_F_080860B8.S"
.thumb
F_080860B8:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r3, =CardListData
    ldr	r2, =CardListScreen
    ldr	r1, =CardListScreen_unk_1804_0
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    ldr	r4, =0x00001806
    add	r0, r2, r4
    ldrh	r4, [r0, #0]
    lsr	r0, r4, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r4, r1, r0
    ldr	r0, =CardListScreen_unk_1818_0
    add	r2, r2, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #8]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    cmp	r0, #7
    beq	.L_skip
    cmp	r0, #7
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #9
    bgt	.L_skip_4
    cmp	r5, #0
    beq	.L_skip_5
    ldr	r2, =CardListHalf_unk_70C0_0
    add	r0, r3, r2
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #20
    lsr	r1, r1, #20
    movs	r0, #41
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r1, r4, #0
    cmp	r5, #0
    beq	.L_skip_7
    ldr	r2, =CardListHalf_count
    add	r0, r3, r2
    ldrh	r0, [r0, #0]
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_8
    add	r1, #1
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    cmp	r1, #0
    beq	.L_skip_8
    sub	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_8:
    cmp	r1, r4
    bne	.L_skip_9
    movs	r0, #3
    bl	PlaySfx
.L_skip_3:
    movs	r0, #0
    b	.L_return
.L_skip_9:
    movs	r0, #40
    b	.L_skip_6
.L_skip_5:
    ldr	r4, =CardListHalf_unk_70C0_0
    add	r0, r3, r4
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #20
    lsr	r1, r1, #20
    movs	r0, #42
.L_skip_6:
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r1, =0x000070C0
    add	r0, r3, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #20
    lsr	r1, r1, #20
    movs	r0, #39
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
.L_skip_10:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
