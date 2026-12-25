.file "drawListScrollBar.S"
.thumb
DrawListScrollBar:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r3, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r3, r1
    ldr	r4, [r0, #0]
    lsl	r0, r4, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r1, r0
    add	r1, r1, r3
    ldr	r2, =0x000070C0
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r2, #150
    lsl	r2, r2, #5
    add	r1, r1, r2
    add	r1, r1, r0
    ldrh	r5, [r1, #0]
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_no_groups
    add	r1, r2, r0
    movs	r0, #30
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #232
    mov	r8, r1
    mov	sl, r3
    mov	r9, r2
    cmp	r0, #2
    bne	.L_skip
    movs	r0, #240
    lsl	r0, r0, #11
    and	r4, r0
    cmp	r4, #0
    bne	.L_skip
    movs	r2, #112
    mov	r8, r2
.L_skip:
    ldr	r0, =CardListData_tutorial
    add	r0, sl
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r9
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip_2
    movs	r4, #5
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =CardListScreen_no_groups
    add	r0, r9
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_4
    cmp	r1, #6
    bne	.L_skip_5
    add	r0, r5, #0
    movs	r1, #9
    b	.L_skip_6
    .ltorg
.L_skip_5:
    add	r0, r5, #0
    movs	r1, #14
.L_skip_6:
    bl	__modsi3
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_4:
    add	r0, r5, #0
    movs	r1, #7
    bl	__modsi3
    cmp	r0, #0
    beq	.L_skip_8
.L_skip_7:
    add	r2, r5, #0
    ldr	r0, =CardListScreen_no_groups
    add	r0, r9
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_9
    movs	r4, #14
    cmp	r1, #6
    bne	.L_skip_10
    movs	r4, #9
    b	.L_skip_10
    .ltorg
.L_skip_9:
    movs	r4, #7
.L_skip_10:
    ldr	r0, =CardListScreen_no_groups
    add	r0, r9
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_11
    cmp	r1, #6
    bne	.L_skip_12
    add	r0, r2, #0
    movs	r1, #9
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    add	r0, r2, #0
    movs	r1, #14
    b	.L_skip_13
.L_skip_11:
    add	r0, r2, #0
    movs	r1, #7
.L_skip_13:
    bl	__modsi3
    sub	r0, r4, r0
    add	r0, r5, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r5, r0, #0
.L_skip_8:
    ldr	r0, =CardListScreen_no_groups
    add	r0, r9
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_14
    movs	r0, #70
    cmp	r1, #6
    bne	.L_skip_15
    movs	r0, #45
    b	.L_skip_15
    .ltorg
.L_skip_14:
    movs	r0, #35
.L_skip_15:
    add	r4, r0, #0
.L_skip_3:
    cmp	r5, r4
    bhi	.L_skip_16
    movs	r7, #76
    movs	r6, #0
    b	.L_skip_17
.L_skip_16:
    movs	r6, #76
    add	r0, r4, #0
    mul	r0, r6
    add	r1, r5, #0
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    cmp	r7, #7
    bhi	.L_skip_18
    movs	r7, #8
.L_skip_18:
    sub	r1, r6, r7
    ldr	r0, =CardListData_tutorial
    add	r0, sl
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r9
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    mul	r0, r1
    sub	r1, r5, r4
    bl	__divsi3
    add	r6, r0, #0
.L_skip_17:
    sub	r4, r7, #6
    lsl	r4, r4, #16
    lsr	r7, r4, #16
    add	r0, r6, #0
    add	r0, #29
    lsl	r0, r0, #16
    mov	r3, r8
    orr	r0, r3
    ldr	r2, =0x00001AAC
    movs	r1, #0
    bl	AddOamEntry
    add	r6, #3
    lsr	r0, r4, #19
    cmp	r0, #0
    beq	.L_skip_19
    add	r5, r0, #0
    lsl	r0, r6, #16
    movs	r1, #136
    lsl	r1, r1, #14
    add	r4, r0, r1
.L_loop:
    mov	r0, r8
    orr	r0, r4
    movs	r1, #0
    ldr	r2, =0x00001AAE
    bl	AddOamEntry
    movs	r2, #128
    lsl	r2, r2, #12
    add	r4, r4, r2
    add	r6, #8
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop
.L_skip_19:
    movs	r0, #7
    and	r7, r0
    cmp	r7, #0
    beq	.L_skip_20
    add	r0, r6, #0
    add	r0, #34
    lsl	r0, r0, #16
    mov	r3, r8
    orr	r0, r3
    ldr	r1, =0x000002B6
    add	r2, r1, #0
    sub	r2, r2, r7
    movs	r3, #192
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #0
    bl	AddOamEntry
    add	r6, r6, r7
.L_skip_20:
    add	r0, r6, #0
    add	r0, #34
    lsl	r0, r0, #16
    mov	r1, r8
    orr	r1, r0
    mov	r8, r1
    ldr	r2, =0x00001AAD
    mov	r0, r8
    movs	r1, #0
    bl	AddOamEntry
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
