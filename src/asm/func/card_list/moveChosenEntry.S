.file "moveChosenEntry.S"
.thumb
MoveChosenEntry:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =0xFFFFF8B8
    add	sp, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #232
    lsl	r1, r1, #3
    add	r1, sp
    str	r0, [r1, #0]
    ldr	r2, =CardListData
    ldr	r1, =CardListScreen
    ldr	r3, =0x00001806
    add	r0, r1, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r7, r0, #24
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    add	r3, r2, #0
    mov	sl, r1
    cmp	r0, #0
    bge	.L_skip
    ldr	r0, =CardListScreen_no_groups
    add	r0, sl
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_2
    movs	r0, #70
    cmp	r1, #6
    bne	.L_skip_3
    movs	r0, #45
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #35
    b	.L_skip_3
.L_skip:
    movs	r0, #5
.L_skip_3:
    add	r6, r0, #0
    ldr	r0, =CardListScreen_scroll
    add	r0, sl
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r4, r0, #20
    add	r0, r4, r7
    mov	r9, r0
    ldr	r1, =0x000070BE
    add	r0, r3, r1
    ldrh	r0, [r0, #0]
    mov	r8, r9
    movs	r5, #0
    movs	r3, #232
    lsl	r3, r3, #3
    add	r3, sp
    ldr	r3, [r3, #0]
    cmp	r3, #0
    bne	.L_skip_4
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_6
    .ltorg
.L_skip_4:
    sub	r0, #1
    cmp	r8, r0
    blt	.L_skip_5
.L_skip_6:
    movs	r0, #3
    bl	PlaySfx
    movs	r0, #0
    b	.L_skip_7
.L_skip_5:
    movs	r0, #0
    ldr	r1, =0x00000744
    add	r1, sp
    str	r2, [r1, #0]
    bl	PlaySfx
    ldr	r3, =0x00000744
    add	r3, sp
    ldr	r2, [r3, #0]
    movs	r0, #232
    lsl	r0, r0, #3
    add	r0, sp
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_8
    mov	r0, r8
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    sub	r0, r6, #1
    cmp	r7, r0
    blt	.L_skip_9
    movs	r5, #1
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    mov	r0, r8
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    cmp	r7, #0
    bne	.L_skip_9
    movs	r5, #1
    neg	r5, r5
.L_skip_9:
    mov	r1, r9
    lsl	r0, r1, #1
    ldr	r3, =0x000012E8
    add	r1, r2, r3
    add	r0, r0, r1
    mov	ip, r0
    mov	r3, r8
    lsl	r0, r3, #1
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    mov	r3, ip
    strh	r0, [r3, #0]
    ldr	r3, =0x000070C0
    add	r0, r2, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    strh	r0, [r1, #0]
    ldr	r6, =CardListScreen
    ldr	r1, =CardListData
    ldr	r2, =2 * CARD_LIST_HALF_SIZE
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    mov	sl, r6
    cmp	r0, #0
    bge	.L_skip_10
    ldr	r1, =CardListScreen_no_groups
    add	r0, r6, r1
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_11
    cmp	r1, #6
    bne	.L_skip_12
    lsl	r0, r5, #3
    add	r0, r0, r5
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    lsl	r0, r5, #3
    sub	r0, r0, r5
    lsl	r0, r0, #1
    b	.L_skip_13
.L_skip_11:
    lsl	r0, r5, #3
    sub	r0, r0, r5
.L_skip_13:
    add	r0, r4, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
    ldr	r3, =CardListScreen_scroll
    add	r3, sl
    ldr	r1, =0x00000FFF
    and	r1, r4
    lsl	r1, r1, #6
    ldr	r0, [r3, #0]
    ldr	r2, =0xFFFC003F
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    mov	r2, r8
    sub	r1, r2, r4
    ldr	r2, =0x00001806
    add	r2, sl
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    bl	DrawFirstListPictures
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    add	r0, r4, r5
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r0, =CardListScreen_scroll
    add	r3, r6, r0
    ldr	r1, =0x00000FFF
    and	r1, r4
    lsl	r1, r1, #6
    ldr	r0, [r3, #0]
    ldr	r2, =0xFFFC003F
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    mov	r2, r8
    sub	r1, r2, r4
    ldr	r3, =0x00001806
    add	r2, r6, r3
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    cmp	r5, #0
    beq	.L_skip_15
    mov	r0, ip
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #2
    ldr	r2, =CardListData
    add	r1, r1, r2
    mov	r0, r8
    bl	DrawFirstListName
    lsl	r0, r7, #7
    ldr	r3, =VRAM + 0x900
    add	r7, r0, r3
    add	r0, r7, #0
    movs	r1, #128
    bl	FastClearMemory
.L_skip_15:
    mov	r0, r9
    movs	r1, #6
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r4, #58
    mul	r0, r4
    movs	r6, #161
    lsl	r6, r6, #1
    add	r0, r0, r6
    lsl	r0, r0, #5
    ldr	r5, =VRAM + 0x8000
    add	r7, r0, r5
    mov	r0, r8
    movs	r1, #6
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mul	r4, r0
    add	r4, r4, r6
    lsl	r4, r4, #5
    add	r4, r4, r5
    movs	r5, #232
    lsl	r5, r5, #3
    mov	r0, sp
    add	r1, r7, #0
    add	r2, r5, #0
    bl	LoadDataInWordChuncks
    add	r0, r7, #0
    add	r1, r4, #0
    add	r2, r5, #0
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    mov	r1, sp
    add	r2, r5, #0
    bl	LoadDataInWordChuncks
    bl	PlaceFirstListNames
.L_skip_14:
    bl	DrawCardListCursor
    movs	r0, #1
.L_skip_7:
    movs	r3, #233
    lsl	r3, r3, #3
    add	sp, r3
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
