.file "drawNameAtListTop.S"
.thumb
DrawNameAtListTop:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r0, =CardListData
    mov	ip, r0
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r0, ip
    ldr	r6, [r0, #0]
    lsl	r1, r6, #13
    mov	r9, r1
    lsr	r0, r1, #28
    ldr	r4, =CARD_LIST_HALF_SIZE
    mov	r8, r4
    mov	r7, r8
    mul	r7, r0
    add	r0, r7, #0
    mov	r1, ip
    add	r5, r0, r1
    sub	r4, #4
    add	r0, r5, r4
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r3, r0, #24
    ldr	r1, =CardListScreen
    mov	r7, r9
    lsr	r0, r7, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r4, r0, #20
    lsl	r1, r3, #1
    movs	r7, #150
    lsl	r7, r7, #5
    add	r0, r5, r7
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bge	.L_skip
    lsl	r2, r4, #1
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    ldr	r1, =0x000012E8
    add	r0, r5, r1
    add	r0, r0, r2
    mov	r2, r9
    lsr	r1, r2, #28
    mov	r7, r8
    mul	r7, r1
    add	r1, r7, #0
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #2
    add	r0, ip
    add	r2, r1, r0
.L_skip:
    movs	r0, #240
    lsl	r0, r0, #11
    and	r6, r0
    movs	r0, #128
    lsl	r0, r0, #8
    cmp	r6, r0
    bne	.L_skip_2
    add	r0, r4, #0
    add	r1, r2, #0
    bl	DrawSecondListName
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r4, #0
    add	r1, r2, #0
    bl	DrawFirstListName
.L_skip_3:
    ldr	r0, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    bl	PlaceFirstListNames
    b	.L_return
    .ltorg
.L_skip_4:
    bl	PlaceSecondListNames
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
