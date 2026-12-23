.file "_F_08086990.S"
.thumb
F_08086990:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =CardListScreen
    mov	ip, r0
    ldr	r0, =CardListScreen_unk_1818_0
    add	r0, ip
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #7
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r0, #8
    beq	.L_skip_6
    b	.L_return
.L_skip:
    movs	r0, #5
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    movs	r0, #1
    bl	PlaySfx
    b	.L_return
.L_skip_3:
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
    bge	.L_skip_7
    ldr	r0, =CardListScreen_unk_180C_0
    add	r0, ip
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #2
    beq	.L_skip_8
    movs	r1, #14
    cmp	r2, #6
    bne	.L_skip_9
    movs	r1, #9
    b	.L_skip_9
    .ltorg
.L_skip_8:
    movs	r1, #7
.L_skip_9:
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
    beq	.L_return
    b	.L_skip_10
.L_skip_7:
    movs	r5, #1
.L_skip_10:
    cmp	r6, r7
    bcs	.L_return
    add	r1, r6, r5
    movs	r0, #6
    b	.L_skip_11
.L_skip_6:
    ldr	r0, =CardListScreen_unk_18EC
    add	r0, ip
    ldrh	r6, [r0, #0]
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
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
    bne	.L_skip_12
    movs	r5, #1
.L_skip_12:
    sub	r0, r7, r5
    cmp	r6, r0
    bge	.L_skip_13
    add	r1, r6, r5
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    sub	r1, r7, #1
    cmp	r6, r1
    bge	.L_return
.L_skip_14:
    movs	r0, #17
.L_skip_11:
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    b	.L_return
.L_skip_5:
    ldr	r0, =CardListScreen_unk_18E8
    add	r0, ip
    ldrh	r6, [r0, #0]
    add	r1, r6, #0
    add	r1, #12
    ldr	r0, =CardListScreen_unk_18E6
    add	r0, ip
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bge	.L_return
    add	r1, r6, #1
    movs	r0, #14
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
