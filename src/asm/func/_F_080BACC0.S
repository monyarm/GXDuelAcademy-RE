.file "_F_080BACC0.S"
.thumb
F_080BACC0:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =Tutorial
    ldrb	r4, [r5, #16]
    cmp	r4, #1
    beq	.L_skip
    cmp	r4, #1
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r4, #2
    beq	.L_skip_5
    cmp	r4, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_4
.L_skip_3:
    ldrb	r0, [r5, #18]
    add	r1, r0, #1
    strb	r1, [r5, #18]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #16
    bhi	.L_skip_8
    b	.L_skip_4
.L_skip_8:
    movs	r0, #2
    bl	SetUpTutorialTextBox
    ldrb	r0, [r5, #16]
    add	r0, #1
    strb	r0, [r5, #16]
    strb	r4, [r5, #18]
    b	.L_skip_4
.L_skip:
    ldr	r0, [r5, #12]
    bl	F_080BA834
    ldr	r0, =VRAM + 0x6000
    movs	r1, #0
    bl	CopyTextToBg
    ldrb	r0, [r5, #16]
    add	r0, #1
    strb	r0, [r5, #16]
.L_skip_5:
    ldr	r4, =Tutorial
    ldrh	r0, [r4, #2]
    lsl	r2, r0, #19
    lsr	r1, r2, #20
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #127
    and	r0, r1
    movs	r1, #0
    bl	LoadDuelistPortraitObj
    ldrh	r2, [r4, #2]
    lsl	r0, r2, #19
    lsr	r0, r0, #20
    ldr	r1, =0x00000F7F
    and	r1, r0
    movs	r0, #128
    orr	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFE001
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #2]
.L_skip_9:
    ldrb	r3, [r4, #17]
    add	r1, r3, #0
    cmp	r1, #1
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    cmp	r1, #1
    bgt	.L_skip_12
    cmp	r1, #0
    beq	.L_skip_13
    b	.L_skip_14
    .ltorg
.L_skip_12:
    cmp	r1, #2
.L_skip_15:
    bne	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    cmp	r1, #3
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    b	.L_skip_14
.L_skip_13:
    ldrb	r1, [r4, #3]
    mov	ip, r1
    movs	r0, #32
    mov	r5, ip
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_20
    ldrb	r5, [r4, #8]
    ldrh	r7, [r4, #8]
    lsr	r6, r7, #8
    ldrb	r2, [r4, #6]
    ldrh	r0, [r4, #6]
    lsr	r1, r0, #8
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #1
    add	r0, #42
    cmp	r6, r0
    bne	.L_skip_21
    add	r5, #8
    ldr	r3, =REG_WIN0H
    lsl	r0, r5, #24
    lsr	r0, r0, #24
    movs	r7, #160
    lsl	r7, r7, #7
    add	r1, r7, #0
    orr	r0, r1
    strh	r0, [r3, #0]
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #1
    add	r0, #80
    cmp	r5, r0
    blt	.L_skip_22
    movs	r0, #33
    neg	r0, r0
    mov	r1, ip
    and	r0, r1
    strb	r0, [r4, #3]
    add	r7, #224
    add	r0, r7, #0
    strh	r0, [r3, #0]
    b	.L_skip_22
    .ltorg
.L_skip_21:
    add	r5, #8
    cmp	r5, #223
    ble	.L_skip_23
    ldr	r4, =REG_WIN0H
    ldr	r1, =0x000050E0
    add	r0, r1, #0
    strh	r0, [r4, #0]
    movs	r5, #80
    add	r6, #14
    ldr	r3, =REG_WIN1V
    sub	r1, r6, #1
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    movs	r2, #104
    add	r0, r1, #0
    orr	r0, r2
    strh	r0, [r3, #0]
    ldr	r0, =0x00005050
    strh	r0, [r4, #0]
    ldr	r2, =REG_WIN0V
    add	r0, r6, #0
    add	r0, #13
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldr	r0, =REG_WIN0H
    lsl	r1, r5, #24
    lsr	r1, r1, #24
    movs	r3, #160
    lsl	r3, r3, #7
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
.L_skip_22:
    ldr	r2, =Tutorial
    lsl	r1, r5, #24
    lsr	r1, r1, #24
    lsl	r0, r6, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #8]
    b	.L_skip_14
    .ltorg
.L_skip_11:
    ldr	r2, =SysState
    movs	r5, #164
    lsl	r5, r5, #1
    add	r0, r2, r5
    ldrh	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_20
    movs	r7, #163
    lsl	r7, r7, #1
    add	r1, r2, r7
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
.L_skip_20:
    add	r0, r3, #1
    strb	r0, [r4, #17]
    b	.L_skip_14
    .ltorg
.L_skip_17:
    movs	r0, #1
    ldrb	r1, [r4, #4]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_24
    movs	r0, #1
    bl	SetUpTutorialTextBox
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    strb	r0, [r4, #4]
.L_skip_24:
    ldrb	r1, [r4, #3]
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    movs	r0, #127
    and	r0, r1
    strb	r0, [r4, #3]
    ldrb	r0, [r4, #17]
    add	r0, #1
    strb	r0, [r4, #17]
    b	.L_skip_14
.L_skip_19:
    movs	r0, #64
    ldrb	r5, [r4, #3]
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    beq	.L_skip_25
    movs	r0, #0
    bl	SetUpTutorialTextBox
    ldrb	r0, [r4, #16]
    add	r0, #1
    strb	r0, [r4, #16]
    b	.L_skip_14
.L_skip_25:
    ldr	r0, [r4, #12]
    bl	F_080BA834
    ldr	r0, =VRAM + 0x6000
    movs	r1, #0
    bl	DrawTextOnBg
    strb	r5, [r4, #17]
.L_skip_14:
    ldr	r2, =Tutorial
    ldrh	r0, [r2, #6]
    sub	r0, #1
    lsl	r0, r0, #16
    ldr	r1, =0x040C0000
    cmp	r0, r1
    bhi	.L_skip_26
    movs	r0, #32
    ldrb	r2, [r2, #3]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_26
    bl	DrawTutorialTextArrow
.L_skip_26:
    bl	F_080BA818
    b	.L_skip_4
    .ltorg
.L_skip_7:
    ldrb	r0, [r5, #18]
    add	r1, r0, #1
    strb	r1, [r5, #18]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #16
    bls	.L_skip_4
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x00009FFF
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #0
    strb	r0, [r5, #16]
    strb	r0, [r5, #17]
    strb	r0, [r5, #18]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
