.file "toggleListPictures.S"
.thumb
ToggleListPictures:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r2, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r2
    mov	r8, r0
    ldr	r0, [r0, #0]
    lsl	r3, r0, #13
    lsr	r1, r3, #28
    ldr	r0, =CARD_LIST_HALF_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldr	r4, =0x000070C0
    add	r0, r1, r4
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r5, #150
    lsl	r5, r5, #5
    add	r1, r1, r5
    add	r1, r1, r0
    ldrh	r4, [r1, #0]
    ldr	r6, =CardListScreen
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r1, =0x00001804
    mov	r9, r1
    add	r0, r9
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r7, =0x00001806
    add	r0, r0, r7
    ldrh	r5, [r0, #0]
    lsr	r0, r5, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r5, r1, r0
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #31
    mov	sl, r2
    mov	ip, r6
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r1, =0x00001804
    add	r0, r0, r1
    movs	r1, #32
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
    ldr	r3, =CardListScreen_no_groups
    add	r0, r6, r3
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_5
    cmp	r1, #6
    bne	.L_skip_6
    cmp	r5, #44
    ble	.L_skip_7
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    cmp	r5, #69
    ble	.L_skip_7
    b	.L_skip_8
.L_skip_5:
    cmp	r5, #34
    bgt	.L_skip_8
.L_skip_7:
    ldr	r0, =CardListData_tutorial
    add	r0, sl
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, ip
    ldr	r4, =0x00001804
    add	r0, r0, r4
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    str	r1, [r0, #0]
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, .L_pool_1
    add	r0, sl
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    mov	r1, ip
    add	r6, r0, r1
    add	r2, r5, #0
    ldr	r0, =CardListScreen_no_groups
    add	r0, ip
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_10
    movs	r4, #56
    cmp	r1, #6
    bne	.L_skip_11
    movs	r4, #36
    b	.L_skip_11
    .hword 0x0000
.L_pool_1:
    .word 0x0000E188
    .ltorg
.L_skip_10:
    movs	r4, #28
.L_skip_11:
    ldr	r0, =CardListScreen_no_groups
    add	r0, ip
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_12
    cmp	r1, #6
    bne	.L_skip_13
    add	r0, r2, #0
    movs	r1, #9
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    add	r0, r2, #0
    movs	r1, #14
    b	.L_skip_14
.L_skip_12:
    add	r0, r2, #0
    movs	r1, #7
.L_skip_14:
    bl	__modsi3
    add	r0, r4, r0
    sub	r2, r5, r0
    ldr	r4, =0x00001804
    add	r3, r6, r4
    lsl	r2, r2, #20
    lsr	r2, r2, #14
    ldr	r0, [r3, #0]
    ldr	r1, =0xFFFC003F
    and	r0, r1
    orr	r0, r2
    str	r0, [r3, #0]
.L_skip_9:
    ldr	r1, =CardListScreen
    ldr	r0, =CardListData_tutorial
    add	r0, sl
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r2, r0, #28
    lsl	r2, r2, #2
    add	r2, r2, r1
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    sub	r1, r5, r1
    ldr	r3, =0x00001806
    add	r2, r2, r3
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r4, [r2, #0]
    and	r0, r4
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_4
    .ltorg
.L_skip_3:
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r0, r9
    movs	r1, #33
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    cmp	r5, #4
    bhi	.L_skip_15
    mov	r3, r8
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r0, r9
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    str	r1, [r0, #0]
    ldr	r1, [r3, #0]
    lsl	r1, r1, #13
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r6
    add	r1, r1, r7
    movs	r0, #255
    and	r5, r0
    lsl	r2, r5, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r4, [r1, #0]
    and	r0, r4
    orr	r0, r2
    strh	r0, [r1, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    sub	r0, r4, r5
    cmp	r0, #5
    bgt	.L_skip_16
    mov	r1, r8
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r0, r0, r7
    ldr	r1, =0xFFFFFC03
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #16
    orr	r1, r2
    strh	r1, [r0, #0]
    mov	r3, r8
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r3, r0, #28
    lsl	r3, r3, #2
    add	r3, r3, r6
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r0, r0, r7
    ldrh	r4, [r0, #0]
    lsr	r0, r4, #2
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    mov	r1, r8
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r4, r0, #28
    lsl	r4, r4, #2
    add	r4, r4, r6
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r0, r0, r7
    ldrh	r2, [r0, #0]
    lsr	r0, r2, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r1, #5
    bl	__umodsi3
    add	r4, r4, r7
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #2
    ldr	r1, =0xFFFFFC03
    ldrh	r3, [r4, #0]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r4, #0]
    mov	r4, r8
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r3, r0, #28
    lsl	r3, r3, #2
    add	r3, r3, r6
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    lsr	r0, r1, #2
.L_skip_17:
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r0, r5, r0
    add	r3, r9
    lsl	r0, r0, #20
    lsr	r0, r0, #14
    ldr	r1, [r3, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
.L_skip_4:
    ldr	r4, =CardListData_tutorial
    add	r4, sl
    ldr	r1, [r4, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    add	r1, r0, #0
    ldr	r2, =CARD_LIST_HALF_SIZE
    mul	r1, r2
    add	r1, sl
    sub	r2, #4
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	GetCardListCard
    ldr	r0, [r4, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_18
    ldr	r1, =CardListScreen
    ldr	r3, =CardListScreen_scroll + 0x4
    add	r1, r1, r3
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    bl	DrawSecondListPictures
    b	.L_skip_20
    .ltorg
.L_skip_19:
    bl	ShowSecondListNames
    b	.L_skip_20
.L_skip_18:
    ldr	r1, =CardListScreen
    ldr	r4, =CardListScreen_scroll
    add	r1, r1, r4
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_21
    bl	DrawFirstListPictures
    b	.L_skip_20
    .ltorg
.L_skip_21:
    bl	ShowFirstListNames
.L_skip_20:
    bl	DrawCardListCursor
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
