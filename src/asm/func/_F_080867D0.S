.file "_F_080867D0.S"
.thumb
F_080867D0:
    push	{r4, r5, r6, lr}
    ldr	r5, =CardListScreen
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    add	r6, r5, #0
    cmp	r0, #7
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r0, #7
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_return
    .ltorg
.L_skip_3:
    cmp	r0, #8
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r0, #9
    beq	.L_skip_7
    b	.L_return
.L_skip_4:
    ldr	r0, =CardListData
    ldr	r4, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r4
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
    bge	.L_skip_8
    ldr	r1, =CardListScreen_unk_180C_0
    add	r0, r5, r1
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #2
    beq	.L_skip_9
    movs	r0, #13
    cmp	r2, #6
    bne	.L_skip_10
    movs	r0, #8
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    movs	r0, #6
.L_skip_10:
    add	r2, r0, #0
    ldr	r5, =0x0000180C
    add	r0, r6, r5
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_11
    movs	r0, #14
    cmp	r1, #6
    bne	.L_skip_12
    movs	r0, #9
    b	.L_skip_12
    .ltorg
.L_skip_11:
    movs	r0, #7
    b	.L_skip_12
.L_skip_8:
    movs	r2, #0
    movs	r0, #1
.L_skip_12:
    cmp	r4, r2
    bhi	.L_skip_13
    movs	r0, #1
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_180C_0
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    sub	r1, r4, r0
    movs	r0, #6
    b	.L_skip_16
.L_skip_7:
    movs	r0, #1
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    ldr	r4, =0x0000180C
    add	r1, r5, r4
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_15
.L_skip_14:
    movs	r0, #3
    bl	PlaySfx
    b	.L_return
    .ltorg
.L_skip_15:
    movs	r0, #2
    bl	PlaySfx
    b	.L_return
.L_skip_6:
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
    bne	.L_skip_17
    movs	r0, #1
.L_skip_17:
    cmp	r4, r0
    bcc	.L_skip_18
    sub	r1, r4, r0
    movs	r0, #17
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    cmp	r4, #0
    beq	.L_return
    movs	r0, #17
    movs	r1, #0
.L_skip_16:
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    b	.L_return
.L_skip_2:
    ldr	r4, =0x000018E8
    add	r0, r5, r4
    ldrh	r4, [r0, #0]
    cmp	r4, #0
    beq	.L_return
    sub	r1, r4, #1
    movs	r0, #14
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
