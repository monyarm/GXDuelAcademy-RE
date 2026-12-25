.file "startCardFlight.S"
.thumb
StartCardFlight:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #0]
    mov	r7, r8
    add	r7, #1
    movs	r0, #1
    and	r7, r0
    ldr	r2, =CARD_LIST_HALF_SIZE
    mov	r0, r8
    mul	r0, r2
    ldr	r1, =CardListData
    add	r0, r0, r1
    add	r4, r7, #0
    mul	r4, r2
    add	r4, r4, r1
    ldr	r5, =0x000070C0
    add	r0, r0, r5
    ldr	r1, [r0, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    ldr	r2, [sp, #0]
    bl	FindRowOfCard
    add	r6, r0, #0
    add	r4, r4, r5
    ldr	r1, [r4, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    ldr	r2, [sp, #0]
    bl	FindRowOfCard
    add	r5, r0, #0
    movs	r0, #0
    mov	r9, r0
    ldr	r1, =REG_BG1CNT
    ldr	r2, =0x00004308
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r0, =REG_BG1HOFS
    movs	r4, #0
    mov	r3, r9
    strh	r3, [r0, #0]
    add	r0, #2
    strh	r3, [r0, #0]
    ldr	r3, =CardListScreen
    ldr	r0, =CardListScreen_card_motion
    add	r2, r3, r0
    ldr	r0, =0x0000FF0F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r2, #199
    lsl	r2, r2, #5
    add	r1, r3, r2
    mov	r0, r9
    strh	r0, [r1, #0]
    mov	r2, r8
    cmp	r2, #1
    bne	.L_skip
    movs	r0, #128
    lsl	r0, r0, #8
    strh	r0, [r1, #0]
    movs	r0, #240
    mov	r9, r0
.L_skip:
    ldr	r2, =CardListScreen_no_groups
    add	r0, r3, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #2
    beq	.L_skip_6
    b	.L_skip_5
.L_skip_4:
    movs	r0, #240
    ldrh	r3, [r1, #0]
    orr	r0, r3
    strh	r0, [r1, #0]
    b	.L_skip_5
.L_skip_6:
    movs	r0, #240
    ldrh	r2, [r1, #0]
    orr	r0, r2
    strh	r0, [r1, #0]
    movs	r1, #136
    lsl	r1, r1, #1
    add	r1, r9
    add	r0, r1, #0
    asr	r0, r0, #9
    lsl	r0, r0, #9
    sub	r0, r1, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_7
.L_skip_2:
    movs	r0, #120
    ldrh	r3, [r1, #0]
    orr	r0, r3
    strh	r0, [r1, #0]
    mov	r0, r9
    lsr	r0, r0, #1
.L_skip_7:
    mov	r9, r0
.L_skip_5:
    mov	r1, r9
    lsr	r1, r1, #3
    mov	r9, r1
    ldr	r1, =CardListScreen
    ldr	r0, =CardListData
    ldr	r2, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    mov	sl, r1
    cmp	r0, #0
    blt	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    ldr	r0, =CardListScreen_no_groups
    add	r0, sl
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #2
    beq	.L_skip_10
    movs	r1, #14
    cmp	r2, #6
    bne	.L_skip_11
    movs	r1, #9
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r1, #7
.L_skip_11:
    add	r7, r1, #0
    lsl	r0, r7, #2
    add	r0, r0, r7
    lsl	r1, r0, #16
    lsr	r2, r1, #16
    cmp	r6, #0
    blt	.L_skip_12
    mov	r3, r8
    lsl	r0, r3, #2
    add	r0, sl
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    sub	r6, r6, r0
    cmp	r6, #0
    blt	.L_skip_12
    cmp	r6, r2
    blt	.L_skip_13
.L_skip_12:
    lsr	r6, r1, #17
.L_skip_13:
    cmp	r5, #0
    blt	.L_skip_14
    mov	r1, r8
    lsl	r0, r1, #2
    add	r0, sl
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    sub	r5, r5, r0
    cmp	r5, #0
    blt	.L_skip_14
    cmp	r5, r2
    blt	.L_skip_15
.L_skip_14:
    lsr	r5, r2, #1
.L_skip_15:
    add	r0, r6, #0
    add	r1, r7, #0
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r5, #0
    add	r1, r7, #0
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r3, #1
    mov	r1, r8
    cmp	r1, #1
    bne	.L_skip_16
    ldr	r3, =0x0000FFFF
.L_skip_16:
    movs	r2, #199
    lsl	r2, r2, #5
    add	r2, sl
    sub	r1, r0, r4
    lsl	r0, r3, #4
    mul	r0, r1
    ldrh	r3, [r2, #0]
    add	r0, r3, r0
    strh	r0, [r2, #0]
    add	r0, r6, #0
    add	r1, r7, #0
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r5, #0
    add	r1, r7, #0
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, r4
    bls	.L_skip_17
    sub	r0, r0, r4
    lsl	r0, r0, #4
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    sub	r0, r4, r0
    lsl	r0, r0, #4
    ldr	r2, =0xFFFF8000
    add	r1, r2, #0
    orr	r0, r1
.L_skip_18:
    ldr	r1, =CardListScreen_flight_speed_y
    add	r1, sl
    strh	r0, [r1, #0]
    ldr	r1, =CardListScreen_no_groups
    add	r1, sl
    movs	r0, #30
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #2
    beq	.L_skip_19
    mov	r0, r9
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
.L_skip_19:
    add	r0, r6, #0
    add	r1, r7, #0
    bl	__modsi3
    lsl	r0, r0, #1
    add	r0, r9
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    add	r0, r6, #0
    add	r1, r7, #0
    bl	__divsi3
    lsl	r0, r0, #7
    ldr	r3, =VRAM + 0x1900
    add	r4, r0, r3
    mov	r1, r9
    lsl	r0, r1, #1
    add	r4, r4, r0
    ldr	r1, =card_stats
    ldr	r2, [sp, #0]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_20
    cmp	r0, #22
    bne	.L_skip_21
    movs	r5, #126
    b	.L_skip_22
    .ltorg
.L_skip_20:
    movs	r5, #128
    b	.L_skip_22
.L_skip_21:
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #1
    movs	r3, #236
    lsl	r3, r3, #15
    add	r0, r0, r3
    lsr	r5, r0, #16
.L_skip_22:
    movs	r1, #160
    lsl	r1, r1, #8
    add	r0, r1, #0
    orr	r5, r0
    mov	r2, r9
    cmp	r2, #31
    bls	.L_skip_23
    movs	r3, #248
    lsl	r3, r3, #3
    add	r4, r4, r3
.L_skip_23:
    strh	r5, [r4, #0]
    add	r1, r4, #0
    add	r1, #64
    add	r0, r5, #0
    add	r0, #12
    strh	r0, [r1, #0]
    mov	r0, r9
    cmp	r0, #31
    bne	.L_skip_24
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r4, r1
.L_skip_24:
    add	r0, r5, #1
    strh	r0, [r4, #2]
    add	r1, r4, #0
    add	r1, #66
    add	r0, #12
    b	.L_skip_25
.L_skip_9:
    cmp	r6, #0
    blt	.L_skip_26
    mov	r2, r8
    lsl	r0, r2, #2
    add	r0, sl
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    sub	r6, r6, r0
    cmp	r6, #4
    bls	.L_skip_27
.L_skip_26:
    movs	r6, #2
.L_skip_27:
    cmp	r5, #0
    blt	.L_skip_28
    lsl	r0, r7, #2
    add	r0, sl
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    sub	r5, r5, r0
    cmp	r5, #4
    bls	.L_skip_29
.L_skip_28:
    movs	r5, #2
.L_skip_29:
    cmp	r5, r6
    blt	.L_skip_30
    sub	r0, r5, r6
    lsl	r0, r0, #4
    ldr	r1, =CardListScreen_flight_speed_y
    add	r1, sl
    strh	r0, [r1, #0]
    b	.L_skip_31
    .ltorg
.L_skip_30:
    sub	r0, r6, r5
    lsl	r0, r0, #4
    ldr	r2, =0xFFFF8000
    add	r1, r2, #0
    ldr	r2, =CardListScreen_flight_speed_y
    add	r2, sl
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_31:
    movs	r5, #194
    lsl	r0, r6, #7
    ldr	r3, =VRAM + 0x1900
    add	r4, r0, r3
    mov	r1, r9
    lsl	r0, r1, #1
    add	r4, r4, r0
    movs	r6, #29
    ldr	r1, =CardListScreen_no_groups
    add	r1, sl
    movs	r0, #30
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip_32
    movs	r6, #14
.L_skip_32:
    movs	r3, #0
    cmp	r3, r6
    bge	.L_skip_33
.L_loop:
    movs	r1, #0
    mov	r2, r9
    add	r0, r2, r3
    cmp	r0, #31
    ble	.L_skip_34
    movs	r1, #248
    lsl	r1, r1, #2
.L_skip_34:
    lsl	r0, r1, #1
    add	r0, r0, r4
    add	r2, r5, #0
    add	r1, r2, #1
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    strh	r2, [r0, #0]
    add	r4, #2
    add	r3, #1
    cmp	r3, r6
    blt	.L_loop
.L_skip_33:
    add	r0, r5, #0
    add	r0, #64
    sub	r0, r0, r6
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r0, #32
    sub	r0, r0, r6
    lsl	r0, r0, #1
    add	r4, r4, r0
    movs	r3, #0
    cmp	r3, r6
    bge	.L_skip_35
.L_loop_2:
    movs	r1, #0
    mov	r2, r9
    add	r0, r2, r3
    cmp	r0, #31
    ble	.L_skip_36
    movs	r1, #248
    lsl	r1, r1, #2
.L_skip_36:
    lsl	r0, r1, #1
    add	r0, r0, r4
    add	r2, r5, #0
    add	r1, r2, #1
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    strh	r2, [r0, #0]
    add	r4, #2
    add	r3, #1
    cmp	r3, r6
    blt	.L_loop_2
.L_skip_35:
    ldr	r1, =REG_BG1HOFS
    ldr	r3, =0x000001FD
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #255
.L_skip_25:
    strh	r0, [r1, #0]
    movs	r0, #128
    lsl	r0, r0, #19
    ldrh	r1, [r0, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
