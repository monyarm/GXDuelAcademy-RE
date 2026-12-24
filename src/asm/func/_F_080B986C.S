.file "_F_080B986C.S"
.thumb
F_080B986C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r5, =CardListScreen + 0x1000
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003F41
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x00000A06
    add	r0, r3, #0
    strh	r0, [r1, #0]
    bl	DrawDeckListTabs
    movs	r4, #128
    lsl	r4, r4, #1
    add	r5, r5, r4
    movs	r6, #227
    lsl	r6, r6, #3
    add	r0, r5, r6
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    cmp	r0, #15
    bhi	.L_case_2
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
.L_case_3:
    movs	r0, #1
    bl	F_080AC14C
    b	.L_return
.L_case_2:
    movs	r2, #0
    ldr	r0, =SysState
    mov	r9, r0
    movs	r4, #2
.L_loop_2:
    add	r3, r2, #1
    movs	r1, #29
.L_loop:
    strh	r4, [r5, #0]
    add	r5, #2
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    add	r5, #4
    add	r2, r3, #0
    cmp	r2, #9
    ble	.L_loop_2
    b	.L_skip
    .ltorg
.L_case:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_180C_0
    add	r0, r0, r1
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r2, #29
    mov	sl, r2
    ldr	r6, =CardListData
    cmp	r1, #2
    bne	.L_skip_2
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r0, r6, r3
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    movs	r4, #14
    mov	sl, r4
.L_skip_2:
    ldr	r0, =CardListData_unk_E188_0
    add	r4, r6, r0
    ldr	r1, [r4, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    add	r1, r0, #0
    ldr	r2, =CARD_LIST_HALF_SIZE
    mul	r1, r2
    add	r1, r1, r6
    sub	r2, #4
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	GetCardListCard
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r1, =CardListScreen
    ldr	r2, [r4, #0]
    lsl	r0, r2, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r3, =0x00001806
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    lsl	r7, r0, #1
    add	r0, r7, #1
    mov	ip, r0
    ldr	r4, =CardListScreen_unk_180C_0
    add	r1, r1, r4
    movs	r0, #30
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #2
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    movs	r0, #240
    lsl	r0, r0, #11
    and	r2, r0
    cmp	r2, #0
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    movs	r4, #15
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r1, =CardListScreen
    ldr	r3, [r4, #0]
    lsl	r2, r3, #13
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r6, =0x00001804
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    mov	r8, r1
    cmp	r0, #0
    blt	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r2, =0x00001806
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r3, r0, #24
    ldr	r4, =CardListScreen_unk_180C_0
    add	r0, r1, r4
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #2
    beq	.L_skip_11
    cmp	r2, #6
    bne	.L_skip_12
    add	r0, r3, #0
    movs	r1, #9
    b	.L_skip_13
    .ltorg
.L_skip_12:
    add	r0, r3, #0
    movs	r1, #14
    b	.L_skip_13
.L_skip_11:
    add	r0, r3, #0
    movs	r1, #7
.L_skip_13:
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
    ldr	r1, =CardListData
    ldr	r6, =2 * CARD_LIST_HALF_SIZE
    add	r0, r1, r6
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r8
    ldr	r2, =0x00001806
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r3, r0, #24
    ldr	r0, =CardListScreen_unk_180C_0
    add	r0, r8
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    add	r6, r1, #0
    cmp	r2, #2
    beq	.L_skip_14
    cmp	r2, #6
    bne	.L_skip_15
    add	r0, r3, #0
    movs	r1, #9
    b	.L_skip_16
    .ltorg
.L_skip_15:
    add	r0, r3, #0
    movs	r1, #14
    b	.L_skip_16
.L_skip_14:
    add	r0, r3, #0
    movs	r1, #7
.L_skip_16:
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r0, r0, #17
    lsr	r7, r0, #16
    movs	r3, #1
    mov	ip, r3
    mov	r0, ip
    orr	r0, r7
    mov	ip, r0
    ldr	r1, =CardListScreen_unk_180C_0
    add	r1, r8
    movs	r0, #30
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip_17
    ldr	r1, =0x0000E188
    add	r0, r6, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_18
    lsl	r0, r4, #17
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    lsl	r0, r4, #17
    movs	r2, #240
    lsl	r2, r2, #12
    add	r0, r0, r2
    b	.L_skip_19
.L_skip_17:
    lsl	r0, r4, #1
    add	r0, #1
    lsl	r0, r0, #16
.L_skip_19:
    lsr	r4, r0, #16
    add	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_20
.L_skip_10:
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r4, =0x00001806
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    lsl	r7, r0, #1
    add	r0, r7, #1
    mov	ip, r0
    ldr	r6, =0x0000180C
    add	r1, r1, r6
    movs	r0, #30
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip_5
    movs	r0, #240
    lsl	r0, r0, #11
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip_21
.L_skip_7:
    movs	r4, #0
    movs	r0, #14
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    movs	r4, #15
    b	.L_skip_8
.L_skip_5:
    movs	r4, #0
.L_skip_8:
    movs	r0, #29
.L_skip_20:
    movs	r2, #0
    ldr	r1, =SysState
    mov	r9, r1
    movs	r3, #2
    mov	r8, r3
.L_loop_4:
    movs	r1, #0
    add	r3, r2, #1
.L_loop_3:
    cmp	sl, r1
    bne	.L_skip_22
    movs	r6, #0
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    cmp	r4, r1
    bgt	.L_skip_24
    cmp	r1, r0
    bgt	.L_skip_24
    cmp	r7, r2
    bgt	.L_skip_24
    cmp	r2, ip
    bgt	.L_skip_24
    movs	r6, #0
    b	.L_skip_23
.L_skip_24:
    mov	r6, r8
.L_skip_23:
    strh	r6, [r5, #0]
    add	r5, #2
    add	r1, #1
    cmp	r1, #29
    ble	.L_loop_3
    add	r5, #4
    add	r2, r3, #0
    cmp	r2, #9
    ble	.L_loop_4
.L_skip:
    movs	r1, #242
    lsl	r1, r1, #1
    add	r1, r9
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
