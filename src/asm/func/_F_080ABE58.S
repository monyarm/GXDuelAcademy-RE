.file "_F_080ABE58.S"
.thumb
F_080ABE58:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    movs	r6, #0
    movs	r7, #0
    movs	r3, #0
    ldr	r2, =CardListData
    ldr	r1, =0x0000E189
    add	r0, r2, r1
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #3
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =CARD_LIST_HALF_SIZE
    add	r0, r0, r2
    mov	r8, r0
    movs	r0, #120
    and	r0, r1
    cmp	r0, #24
    bne	.L_skip_3
    movs	r4, #0
    ldr	r1, =CARD_LIST_HALF_SIZE + CardListHalf_count
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bge	.L_skip_4
    mov	r5, r8
.L_loop:
    ldr	r0, [r5, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #21
    str	r3, [sp, #8]
    bl	IsFusionMonster
    ldr	r3, [sp, #8]
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, [r5, #0]
    lsr	r0, r0, #11
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r0, r3, r0
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, [r5, #0]
    lsr	r0, r0, #11
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r0, r7, r0
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip_6:
    add	r5, #4
    add	r4, #1
    ldr	r0, =0x000070BE
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    blt	.L_loop
.L_skip_4:
    ldr	r2, =CardListData
    mov	r8, r2
.L_skip_3:
    movs	r4, #0
    ldr	r0, =0x000070BE
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bge	.L_skip_7
    ldr	r0, =CardListData + 0xE189
    mov	r9, r0
    mov	r5, r8
.L_loop_2:
    ldr	r0, [r5, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #21
    str	r3, [sp, #8]
    bl	IsFusionMonster
    ldr	r3, [sp, #8]
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, [r5, #0]
    lsr	r0, r0, #11
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r0, r3, r0
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    b	.L_skip_9
    .ltorg
.L_skip_8:
    movs	r0, #120
    mov	r1, r9
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #24
    bne	.L_skip_10
    ldr	r0, [r5, #0]
    lsr	r0, r0, #11
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    b	.L_skip_11
.L_skip_10:
    ldr	r0, [r5, #0]
    lsl	r2, r0, #11
    lsr	r1, r2, #30
    add	r1, r7, r1
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    lsr	r0, r0, #11
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsr	r2, r2, #30
    sub	r0, r0, r2
.L_skip_11:
    add	r0, r6, r0
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_9:
    add	r5, #4
    add	r4, #1
    ldr	r0, =CardListHalf_count
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_7:
    ldr	r1, =CardListData
    ldr	r2, =CardListData_unk_E194
    add	r0, r1, r2
    strb	r6, [r0, #0]
    add	r2, #1
    add	r0, r1, r2
    strb	r7, [r0, #0]
    ldr	r7, =CardListData_unk_E196
    add	r0, r1, r7
    strb	r3, [r0, #0]
    ldr	r0, =CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    mov	r8, r0
    movs	r4, #0
    ldr	r2, =CARD_LIST_HALF_SIZE + CardListHalf_group_card_counts
    add	r2, r1, r2
    str	r2, [sp, #0]
    ldr	r7, =CARD_LIST_HALF_SIZE + CardListHalf_group_counts
    add	r1, r1, r7
    mov	sl, r1
.L_loop_4:
    lsl	r3, r4, #1
    ldr	r1, [sp, #0]
    add	r0, r1, r3
    movs	r1, #0
    strh	r1, [r0, #0]
    movs	r6, #0
    mov	r2, sl
    add	r0, r2, r3
    add	r7, r4, #1
    str	r7, [sp, #12]
    str	r3, [sp, #4]
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bge	.L_skip_12
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r1, r0, #4
    sub	r1, r1, r0
    ldr	r0, =0x000012D4
    add	r0, r8
    mov	ip, r0
    add	r4, r0, r3
    lsl	r5, r1, #5
    ldr	r1, =0x000012E8
    add	r1, r8
    mov	r9, r1
.L_loop_3:
    mov	r2, r9
    add	r0, r2, r5
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #2
    mov	r7, r8
    add	r2, r7, r0
    ldr	r1, =CardListScreen + 0x180C
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_13
    cmp	r0, #2
    beq	.L_skip_14
    mov	r7, ip
    add	r1, r7, r3
    ldr	r0, [r2, #0]
    lsr	r0, r0, #11
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldrh	r2, [r1, #0]
    add	r0, r2, r0
    strh	r0, [r1, #0]
    b	.L_skip_15
    .ltorg
.L_skip_13:
    ldr	r1, [r2, #0]
    lsr	r0, r1, #11
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r1, #11
    lsr	r1, r1, #30
    sub	r0, r0, r1
    ldrh	r7, [r4, #0]
    add	r0, r7, r0
    b	.L_skip_16
.L_skip_14:
    ldr	r0, [r2, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #30
    ldrh	r1, [r4, #0]
    add	r0, r1, r0
.L_skip_16:
    strh	r0, [r4, #0]
.L_skip_15:
    add	r5, #2
    add	r6, #1
    ldr	r3, [sp, #4]
    mov	r2, sl
    add	r0, r2, r3
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    blt	.L_loop_3
.L_skip_12:
    ldr	r4, [sp, #12]
    cmp	r4, #9
    ble	.L_loop_4
    ldr	r7, =CardListData
    ldr	r0, =0x0000E189
    add	r1, r7, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #24
    bne	.L_skip_2
    mov	r8, r7
    movs	r4, #0
    ldr	r1, =CardListHalf_group_card_counts
    add	r1, r8
    mov	r9, r1
    movs	r5, #150
    lsl	r5, r5, #5
    add	r5, r8
    ldr	r2, =CardListHalf_groups
    add	r2, r8
    mov	sl, r2
.L_loop_6:
    lsl	r3, r4, #1
    mov	r7, r9
    add	r0, r7, r3
    movs	r1, #0
    strh	r1, [r0, #0]
    movs	r6, #0
    add	r0, r5, r3
    add	r1, r4, #1
    str	r1, [sp, #12]
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bge	.L_skip_17
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    mov	r2, sl
    add	r4, r0, r2
.L_loop_5:
    ldrh	r7, [r4, #0]
    lsl	r0, r7, #2
    add	r0, r8
    add	r2, r3, #0
    mov	r7, r9
    add	r1, r7, r3
    ldr	r0, [r0, #0]
    lsr	r0, r0, #11
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldrh	r7, [r1, #0]
    add	r0, r7, r0
    strh	r0, [r1, #0]
    add	r4, #2
    add	r6, #1
    add	r2, r5, r2
    ldrh	r2, [r2, #0]
    cmp	r6, r2
    blt	.L_loop_5
.L_skip_17:
    ldr	r4, [sp, #12]
    cmp	r4, #9
    ble	.L_loop_6
.L_skip_2:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
