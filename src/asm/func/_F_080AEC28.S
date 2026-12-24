.file "_F_080AEC28.S"
.thumb
F_080AEC28:
    push	{r4, r5, r6, lr}
    ldr	r1, =CardListScreen
    ldr	r2, =CardListData
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r3, =0x00001806
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r4, r0, #24
    add	r3, #6
    add	r0, r1, r3
    movs	r3, #30
    ldrb	r0, [r0, #0]
    and	r3, r0
    add	r5, r1, #0
    add	r6, r2, #0
    ldr	r1, =0x0000180C
    add	r0, r5, r1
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
    lsr	r1, r0, #16
    ldr	r2, =0x0000E188
    add	r0, r6, r2
    ldr	r0, [r0, #0]
    lsl	r2, r0, #13
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r3, r0, #20
    cmp	r1, #0
    beq	.L_skip_4
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r2, r0, r5
    ldr	r1, =0x0000180C
    add	r0, r5, r1
    movs	r3, #30
    ldrb	r0, [r0, #0]
    and	r3, r0
    cmp	r3, #2
    beq	.L_skip_5
    cmp	r3, #6
    bne	.L_skip_6
    add	r0, r4, #0
    sub	r0, #9
    b	.L_skip_7
    .ltorg
.L_skip_6:
    add	r0, r4, #0
    sub	r0, #14
    b	.L_skip_7
.L_skip_5:
    sub	r0, r4, #7
.L_skip_7:
    ldr	r3, =0x00001806
    add	r2, r2, r3
    movs	r1, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r3, #0
    beq	.L_skip_9
    ldr	r1, =0x0000180C
    add	r0, r5, r1
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_10
    cmp	r1, #6
    bne	.L_skip_11
    cmp	r3, #8
    ble	.L_skip_12
    b	.L_skip_13
    .ltorg
.L_skip_11:
    cmp	r3, #13
    ble	.L_skip_12
    b	.L_skip_13
.L_skip_10:
    cmp	r3, #6
    bgt	.L_skip_13
.L_skip_12:
    ldr	r2, =0x0000E188
    add	r3, r6, r2
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    str	r1, [r0, #0]
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r2, =0x00001806
    add	r0, r0, r2
    ldr	r1, =0xFFFFFC03
    ldrh	r3, [r0, #0]
    and	r1, r3
    strh	r1, [r0, #0]
    b	.L_skip_14
    .ltorg
.L_skip_13:
    ldr	r1, =0x0000E188
    add	r0, r6, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r1, r0, r5
    ldr	r2, =0x0000180C
    add	r0, r5, r2
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #2
    beq	.L_skip_15
    cmp	r2, #6
    bne	.L_skip_16
    add	r2, r3, #0
    sub	r2, #9
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    add	r2, r3, #0
    sub	r2, #14
    b	.L_skip_17
.L_skip_15:
    sub	r2, r3, #7
.L_skip_17:
    ldr	r0, =0x00001804
    add	r3, r1, r0
    lsl	r2, r2, #20
    lsr	r2, r2, #14
    ldr	r0, [r3, #0]
    ldr	r1, =0xFFFC003F
    and	r0, r1
    orr	r0, r2
    str	r0, [r3, #0]
.L_skip_14:
    ldr	r1, =0x0000E188
    add	r0, r6, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_18
    bl	DrawSecondListPictures
    b	.L_skip_8
    .ltorg
.L_skip_18:
    bl	DrawFirstListPictures
    b	.L_skip_8
.L_skip_9:
    movs	r0, #3
    bl	PlaySfx
    movs	r0, #0
    b	.L_return
.L_skip_8:
    movs	r0, #2
    bl	SetCardMotion
    bl	ShowCardAtCursor
    movs	r0, #0
    bl	PlaySfx
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
