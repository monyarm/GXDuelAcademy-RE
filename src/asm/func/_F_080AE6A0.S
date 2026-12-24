.file "_F_080AE6A0.S"
.thumb
F_080AE6A0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    ldr	r0, =CardListData
    mov	sl, r0
    ldr	r0, =CardListHalf_unk_70C0_0
    add	r0, sl
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r7, r0, #24
    movs	r1, #0
    str	r1, [sp, #0]
    movs	r2, #1
    mov	r8, r2
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_180C_0
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    blt	.L_skip_2
    cmp	r0, #3
    bgt	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r2, #0
    mov	r8, r2
    b	.L_skip_4
.L_skip_2:
    mov	r0, r8
    lsl	r6, r0, #1
    ldr	r0, =CardListScreen + 0x800
    movs	r1, #128
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r5, #9
.L_loop:
    add	r0, r4, #0
    add	r1, r6, #0
    bl	FastClearMemory
    add	r4, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
.L_skip_4:
    ldr	r1, =CardListData
    ldr	r2, =CardListHalf_unk_70C0_0
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r2, #150
    lsl	r2, r2, #5
    add	r1, r1, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_5
    bl	F_080B3150
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r5, #0
    mov	r0, r8
    add	r0, #128
    str	r0, [sp, #4]
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_180C_0
    add	r3, r1, r2
    movs	r0, #30
    mov	r8, r0
.L_loop_3:
    ldr	r4, =CardListScreen + 0x800
    lsl	r0, r5, #6
    ldr	r1, [sp, #4]
    add	r0, r0, r1
    lsl	r0, r0, #1
    add	r4, r0, r4
    ldr	r2, [sp, #0]
    cmp	r2, #0
    beq	.L_skip_6
    mov	r0, r8
    ldrb	r1, [r3, #0]
    and	r0, r1
    cmp	r0, #2
    beq	.L_skip_7
    movs	r1, #56
    cmp	r0, #6
    bne	.L_skip_8
    movs	r1, #36
    b	.L_skip_8
    .ltorg
.L_skip_7:
    movs	r1, #28
.L_skip_8:
    add	r0, r4, #0
    str	r3, [sp, #8]
    bl	FastClearMemory
    add	r4, #64
    mov	r0, r8
    ldr	r3, [sp, #8]
    ldrb	r2, [r3, #0]
    and	r0, r2
    cmp	r0, #2
    beq	.L_skip_9
    movs	r1, #56
    cmp	r0, #6
    bne	.L_skip_10
    movs	r1, #36
    b	.L_skip_10
.L_skip_9:
    movs	r1, #28
.L_skip_10:
    add	r0, r4, #0
    str	r3, [sp, #8]
    bl	FastClearMemory
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #8]
    b	.L_skip_11
.L_skip_6:
    movs	r6, #0
    mov	r0, r8
    ldrb	r1, [r3, #0]
    and	r0, r1
    add	r2, r5, #1
    mov	r9, r2
    cmp	r0, #2
    beq	.L_skip_12
    cmp	r0, #6
    beq	.L_skip_13
.L_loop_2:
    cmp	r6, #13
    ble	.L_skip_13
    b	.L_skip_11
.L_skip_12:
    cmp	r6, #6
    bgt	.L_skip_11
.L_skip_13:
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_scroll
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r1, r0, #20
    mov	r0, r8
    ldrb	r2, [r3, #0]
    and	r0, r2
    cmp	r0, #2
    beq	.L_skip_14
    cmp	r0, #6
    bne	.L_skip_15
    lsl	r0, r5, #3
    add	r0, r0, r5
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    lsl	r0, r5, #3
    sub	r0, r0, r5
    lsl	r0, r0, #1
    b	.L_skip_16
.L_skip_14:
    lsl	r0, r5, #3
    sub	r0, r0, r5
.L_skip_16:
    add	r0, r1, r0
    add	r2, r0, r6
    lsl	r1, r7, #1
    movs	r0, #150
    lsl	r0, r0, #5
    add	r0, sl
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r2, r0
    blt	.L_skip_17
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
    b	.L_skip_18
.L_skip_17:
    lsl	r2, r2, #1
    lsl	r1, r7, #2
    add	r1, r1, r7
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    ldr	r0, =CardListHalf_unk_12E8
    add	r0, sl
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    movs	r0, #0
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
    beq	.L_skip_19
    cmp	r0, #22
    bne	.L_skip_20
    movs	r2, #126
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    movs	r2, #128
    b	.L_skip_21
.L_skip_20:
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    add	r2, r0, #0
    add	r2, #118
.L_skip_21:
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
.L_skip_18:
    add	r6, #1
    mov	r0, r8
    ldrb	r1, [r3, #0]
    and	r0, r1
    cmp	r0, #2
    beq	.L_skip_12
    cmp	r0, #6
    bne	.L_loop_2
    cmp	r6, #8
    ble	.L_skip_13
.L_skip_11:
    mov	r5, r9
    cmp	r5, #4
    bgt	.L_skip_22
    b	.L_loop_3
.L_skip_22:
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_skip_3:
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
