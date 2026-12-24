.file "_F_080AE8F4.S"
.thumb
F_080AE8F4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    ldr	r0, =CardListData + 0x70C4
    mov	sl, r0
    ldr	r0, =0x000070C0
    add	r0, sl
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r7, r0, #24
    movs	r1, #0
    str	r1, [sp, #0]
    movs	r3, #1
    ldr	r0, =0x000070C5
    add	r0, sl
    movs	r1, #120
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #8
    beq	.L_skip
    cmp	r1, #24
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r2, =CardListScreen
    ldr	r4, =CardListScreen_unk_180C_0
    add	r0, r2, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_3
    cmp	r0, #1
    bgt	.L_skip_4
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    b	.L_skip_6
    .ltorg
.L_skip_4:
    cmp	r0, #3
    beq	.L_skip_7
    b	.L_skip_6
.L_skip_3:
    movs	r3, #15
    b	.L_skip_8
.L_skip_7:
    movs	r3, #11
    movs	r1, #0
    movs	r5, #9
    ldr	r4, =CardListScreen_bg_maps + 0x914
    add	r0, r2, r4
.L_loop:
    strh	r1, [r0, #0]
    add	r0, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    b	.L_skip_8
    .ltorg
.L_skip_6:
    lsl	r6, r3, #1
    ldr	r0, =CardListScreen + 0x800
    movs	r1, #128
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r5, #9
.L_loop_2:
    add	r0, r4, #0
    add	r1, r6, #0
    str	r3, [sp, #8]
    bl	FastClearMemory
    add	r4, #64
    sub	r5, #1
    ldr	r3, [sp, #8]
    cmp	r5, #0
    bge	.L_loop_2
.L_skip_8:
    ldr	r1, =CardListData
    ldr	r2, =CARD_LIST_HALF_SIZE + CardListHalf_chosen
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    ldr	r4, =CARD_LIST_HALF_SIZE + CardListHalf_group_counts
    add	r1, r1, r4
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_9
    bl	F_080B31B4
    b	.L_skip_2
    .ltorg
.L_skip_9:
    movs	r5, #0
    add	r3, #128
    str	r3, [sp, #4]
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_180C_0
    add	r3, r0, r1
    movs	r2, #30
    mov	r8, r2
.L_loop_4:
    ldr	r4, =CardListScreen + 0x800
    lsl	r0, r5, #6
    ldr	r1, [sp, #4]
    add	r0, r0, r1
    lsl	r0, r0, #1
    add	r4, r0, r4
    ldr	r2, [sp, #0]
    cmp	r2, #0
    beq	.L_skip_10
    mov	r0, r8
    ldrb	r1, [r3, #0]
    and	r0, r1
    cmp	r0, #2
    beq	.L_skip_11
    movs	r1, #56
    cmp	r0, #6
    bne	.L_skip_12
    movs	r1, #36
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r1, #28
.L_skip_12:
    add	r0, r4, #0
    str	r3, [sp, #8]
    bl	FastClearMemory
    add	r4, #64
    mov	r0, r8
    ldr	r3, [sp, #8]
    ldrb	r2, [r3, #0]
    and	r0, r2
    cmp	r0, #2
    beq	.L_skip_13
    movs	r1, #56
    cmp	r0, #6
    bne	.L_skip_14
    movs	r1, #36
    b	.L_skip_14
.L_skip_13:
    movs	r1, #28
.L_skip_14:
    add	r0, r4, #0
    str	r3, [sp, #8]
    bl	FastClearMemory
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #8]
    b	.L_skip_15
.L_skip_10:
    movs	r6, #0
    mov	r0, r8
    ldrb	r1, [r3, #0]
    and	r0, r1
    add	r2, r5, #1
    mov	r9, r2
    cmp	r0, #2
    beq	.L_skip_16
    cmp	r0, #6
    beq	.L_skip_17
.L_loop_3:
    cmp	r6, #13
    ble	.L_skip_17
    b	.L_skip_15
.L_skip_16:
    cmp	r6, #6
    bgt	.L_skip_15
.L_skip_17:
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_scroll + 0x4
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r1, r0, #20
    mov	r0, r8
    ldrb	r2, [r3, #0]
    and	r0, r2
    cmp	r0, #2
    beq	.L_skip_18
    cmp	r0, #6
    bne	.L_skip_19
    lsl	r0, r5, #3
    add	r0, r0, r5
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    lsl	r0, r5, #3
    sub	r0, r0, r5
    lsl	r0, r0, #1
    b	.L_skip_20
.L_skip_18:
    lsl	r0, r5, #3
    sub	r0, r0, r5
.L_skip_20:
    add	r0, r1, r0
    add	r2, r0, r6
    lsl	r1, r7, #1
    movs	r0, #150
    lsl	r0, r0, #5
    add	r0, sl
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r2, r0
    blt	.L_skip_21
    movs	r1, #0
    strh	r1, [r4, #0]
    strh	r1, [r4, #2]
    add	r0, r4, #0
    add	r0, #64
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    add	r4, #4
    movs	r0, #1
    str	r0, [sp, #0]
    b	.L_skip_22
.L_skip_21:
    lsl	r2, r2, #1
    lsl	r1, r7, #2
    add	r1, r1, r7
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    ldr	r0, =0x000012E8
    add	r0, sl
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    movs	r0, #1
    str	r3, [sp, #8]
    bl	GetCardListCard
    lsl	r0, r0, #16
    ldr	r1, =card_stats
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    ldr	r3, [sp, #8]
    cmp	r0, #21
    beq	.L_skip_23
    cmp	r0, #22
    bne	.L_skip_24
    movs	r2, #126
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    movs	r2, #128
    b	.L_skip_25
.L_skip_24:
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    add	r2, r0, #0
    add	r2, #118
.L_skip_25:
    movs	r0, #160
    lsl	r0, r0, #8
    orr	r2, r0
    strh	r2, [r4, #0]
    add	r0, r2, #1
    strh	r0, [r4, #2]
    add	r1, r4, #0
    add	r1, #64
    add	r0, #11
    strh	r0, [r1, #0]
    add	r1, #2
    add	r0, #1
    strh	r0, [r1, #0]
    add	r4, #4
.L_skip_22:
    add	r6, #1
    mov	r0, r8
    ldrb	r1, [r3, #0]
    and	r0, r1
    cmp	r0, #2
    beq	.L_skip_16
    cmp	r0, #6
    bne	.L_loop_3
    cmp	r6, #8
    ble	.L_skip_17
.L_skip_15:
    mov	r5, r9
    cmp	r5, #4
    bgt	.L_skip_26
    b	.L_loop_4
.L_skip_26:
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_skip_2:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
