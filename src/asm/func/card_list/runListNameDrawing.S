.file "runListNameDrawing.S"
.thumb
RunListNameDrawing:
    push	{r4, r5, r6, r7, lr}
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_card_motion
    add	r1, r2, r0
    movs	r0, #15
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #1
    bls	.L_skip
    b	.L_return
.L_skip:
    ldr	r1, =CardListScreen_scroll
    add	r5, r2, r1
    ldrb	r2, [r5, #0]
    movs	r0, #33
    and	r0, r2
    cmp	r0, #1
    bne	.L_skip_2
    ldr	r6, =CardListData
    ldr	r7, =CardListHalf_chosen
    add	r0, r6, r7
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r3, r0, #24
    ldr	r0, [r5, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #28
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    add	r4, r1, r0
    lsl	r0, r3, #1
    movs	r7, #150
    lsl	r7, r7, #5
    add	r1, r6, r7
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bge	.L_skip_2
    lsl	r2, r4, #1
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    ldr	r1, =CardListHalf_groups
    add	r0, r6, r1
    add	r2, r2, r0
    ldrh	r2, [r2, #0]
    lsl	r0, r2, #2
    add	r1, r0, r6
    add	r0, r4, #0
    bl	DrawFirstListName
    ldr	r0, [r5, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #1
    movs	r1, #31
    neg	r1, r1
    ldrb	r2, [r5, #0]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r5, #0]
    bl	PlaceFirstListNames
    ldr	r0, [r5, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #5
    bls	.L_skip_3
    movs	r0, #2
    neg	r0, r0
    ldrb	r7, [r5, #0]
    and	r0, r7
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
.L_skip_4:
    strb	r0, [r5, #0]
.L_skip_3:
    ldr	r5, =CardListScreen + 0x1808
    ldrb	r2, [r5, #0]
    movs	r0, #33
    and	r0, r2
    cmp	r0, #1
    bne	.L_skip_5
    ldr	r0, =CardListData
    ldr	r1, =0x0000E189
    add	r0, r0, r1
    movs	r1, #120
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #8
    beq	.L_skip_6
    cmp	r1, #24
    bne	.L_skip_5
.L_skip_6:
    ldr	r6, =CardListData + 0x70C4
    ldr	r2, =0x000070C0
    add	r0, r6, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r3, r0, #24
    ldr	r0, [r5, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #28
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    add	r4, r1, r0
    lsl	r0, r3, #1
    movs	r7, #150
    lsl	r7, r7, #5
    add	r1, r6, r7
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bge	.L_skip_7
    lsl	r2, r4, #1
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    ldr	r1, =0x000012E8
    add	r0, r6, r1
    add	r2, r2, r0
    ldrh	r2, [r2, #0]
    lsl	r0, r2, #2
    add	r1, r0, r6
    add	r0, r4, #0
    bl	DrawSecondListName
    ldr	r0, [r5, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #1
    movs	r1, #31
    neg	r1, r1
    ldrb	r2, [r5, #0]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r5, #0]
    bl	PlaceSecondListNames
    ldr	r0, [r5, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #5
    bls	.L_return
    movs	r0, #2
    neg	r0, r0
    ldrb	r7, [r5, #0]
    and	r0, r7
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
    b	.L_skip_8
.L_skip_5:
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
.L_skip_8:
    strb	r0, [r5, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
