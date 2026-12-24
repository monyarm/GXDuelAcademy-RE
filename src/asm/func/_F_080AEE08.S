.file "_F_080AEE08.S"
.thumb
F_080AEE08:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r1, =CardListScreen
    ldr	r2, =CardListData
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r6, =0x00001806
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r4, r0, #24
    ldr	r3, =0x0000180C
    add	r0, r1, r3
    movs	r3, #30
    ldrb	r0, [r0, #0]
    and	r3, r0
    add	r7, r1, #0
    mov	r8, r2
    ldr	r6, =0x0000180C
    add	r0, r7, r6
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip
    cmp	r1, #6
    bne	.L_skip_2
    add	r0, r4, #0
    movs	r1, #9
    b	.L_skip_3
    .ltorg
.L_skip_2:
    add	r0, r4, #0
    movs	r1, #14
    b	.L_skip_3
.L_skip:
    add	r0, r4, #0
    movs	r1, #7
.L_skip_3:
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	ip, r0
    ldr	r0, =CardListData_unk_E188_0
    add	r0, r8
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r7
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r5, r0, #20
    add	r3, r4, r5
    lsr	r0, r1, #28
    ldr	r2, =CARD_LIST_HALF_SIZE
    mul	r0, r2
    add	r0, r8
    ldr	r6, =0x000070C0
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    lsr	r1, r1, #28
    mul	r1, r2
    add	r0, r0, r1
    movs	r1, #150
    lsl	r1, r1, #5
    add	r1, r8
    add	r0, r0, r1
    ldrh	r6, [r0, #0]
    ldr	r1, =0x0000180C
    add	r0, r7, r1
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_4
    cmp	r1, #6
    bne	.L_skip_5
    add	r0, r6, #0
    sub	r0, #9
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r0, r6, #0
    sub	r0, #14
.L_skip_6:
    cmp	r3, r0
    blt	.L_skip_7
    b	.L_skip_8
.L_skip_4:
    sub	r0, r6, #7
    cmp	r3, r0
    bge	.L_skip_8
.L_skip_7:
    mov	r2, ip
    cmp	r2, #3
    bhi	.L_skip_9
    ldr	r0, =CardListData_unk_E188_0
    add	r0, r8
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r1, r0, r7
    ldr	r3, =0x0000180C
    add	r0, r7, r3
    movs	r3, #30
    ldrb	r0, [r0, #0]
    and	r3, r0
    cmp	r3, #2
    beq	.L_skip_10
    cmp	r3, #6
    bne	.L_skip_11
    add	r0, r4, #0
    add	r0, #9
    b	.L_skip_12
    .ltorg
.L_skip_11:
    add	r0, r4, #0
    add	r0, #14
    b	.L_skip_12
.L_skip_10:
    add	r0, r4, #7
.L_skip_12:
    ldr	r6, =0x00001806
    add	r2, r1, r6
    movs	r1, #255
    b	.L_skip_13
    .ltorg
.L_skip_9:
    ldr	r0, =CardListData_unk_E188_0
    add	r0, r8
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r3, r0, r7
    ldr	r6, =0x0000180C
    add	r0, r7, r6
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #2
    beq	.L_skip_14
    cmp	r2, #6
    bne	.L_skip_15
    add	r2, r5, #0
    add	r2, #9
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    add	r2, r5, #0
    add	r2, #14
    b	.L_skip_16
.L_skip_14:
    add	r2, r5, #7
.L_skip_16:
    ldr	r0, =0x00001804
    add	r3, r3, r0
    lsl	r2, r2, #20
    lsr	r2, r2, #14
    ldr	r0, [r3, #0]
    ldr	r1, =0xFFFC003F
    and	r0, r1
    orr	r0, r2
    str	r0, [r3, #0]
    ldr	r0, =CardListData_unk_E188_0
    add	r0, r8
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    beq	.L_skip_17
    b	.L_skip_18
    .ltorg
.L_skip_8:
    sub	r0, r6, #1
    cmp	r3, r0
    blt	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    mov	r1, ip
    cmp	r1, #3
    bls	.L_skip_21
    ldr	r2, =0x0000180C
    add	r0, r7, r2
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_22
    cmp	r1, #6
    bne	.L_skip_23
    add	r0, r5, #0
    add	r0, #45
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    add	r0, r5, #0
    add	r0, #70
.L_skip_24:
    cmp	r0, r6
    blt	.L_skip_25
    b	.L_skip_21
.L_skip_22:
    add	r0, r5, #0
    add	r0, #35
    cmp	r0, r6
    bge	.L_skip_21
.L_skip_25:
    ldr	r3, =0x0000180C
    add	r0, r7, r3
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_26
    cmp	r1, #6
    bne	.L_skip_27
    add	r0, r5, #0
    add	r0, #9
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    add	r0, r5, #0
    add	r0, #14
    b	.L_skip_28
.L_skip_26:
    add	r0, r5, #7
.L_skip_28:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r5, r0, #0
    ldr	r4, =CardListData_unk_E188_0
    add	r4, r8
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r7
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r2, =0x00000FFF
    and	r2, r5
    lsl	r2, r2, #6
    ldr	r1, [r0, #0]
    ldr	r3, =0xFFFC003F
    and	r1, r3
    orr	r1, r2
    str	r1, [r0, #0]
    ldr	r2, [r4, #0]
    lsl	r2, r2, #13
    lsr	r2, r2, #28
    lsl	r2, r2, #2
    add	r2, r2, r7
    add	r1, r5, #1
    sub	r1, r6, r1
    ldr	r3, =0x00001806
    add	r2, r2, r3
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r6, [r2, #0]
    and	r0, r6
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, [r4, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_18
.L_skip_17:
    bl	DrawSecondListPictures
    b	.L_skip_29
    .ltorg
.L_skip_18:
    bl	DrawFirstListPictures
    b	.L_skip_29
.L_skip_21:
    ldr	r0, =CardListData_unk_E188_0
    add	r0, r8
    ldr	r2, [r0, #0]
    lsl	r2, r2, #13
    lsr	r2, r2, #28
    lsl	r2, r2, #2
    add	r2, r2, r7
    add	r1, r5, #1
    sub	r1, r6, r1
    ldr	r0, =0x00001806
    add	r2, r2, r0
    movs	r0, #255
.L_skip_13:
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    movs	r0, #3
    bl	PlaySfx
    movs	r0, #0
    b	.L_return
.L_skip_29:
    movs	r0, #3
    bl	SetCardMotion
    bl	ShowCardAtCursor
    movs	r0, #0
    bl	PlaySfx
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
