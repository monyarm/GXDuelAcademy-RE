.file "_F_080D5EE0.S"
.thumb
F_080D5EE0:
    push	{r4, r5, r6, lr}
    ldr	r0, =SysState
    movs	r1, #232
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldrh	r6, [r0, #28]
    ldr	r1, =ScreenWork
    movs	r0, #64
    ldrb	r1, [r1, #16]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	RunOptionPicker
    b	.L_skip_2
    .ltorg
.L_skip:
    bl	GetPickedOption
.L_skip_2:
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    neg	r0, r4
    orr	r0, r4
    lsr	r0, r0, #31
    bl	RunTextBox
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    bl	F_080C4800
    ldr	r5, =ScreenWork
    movs	r2, #65
    neg	r2, r2
    ldrb	r0, [r5, #16]
    and	r2, r0
    movs	r0, #33
    neg	r0, r0
    and	r2, r0
    strb	r2, [r5, #16]
    ldrb	r1, [r5, #17]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_4
    cmp	r0, #1
    bgt	.L_skip_5
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    cmp	r0, #2
    beq	.L_skip_7
    b	.L_skip_3
.L_skip_6:
    cmp	r4, #1
    bne	.L_skip_3
.L_skip_7:
    movs	r0, #1
    b	.L_return
.L_skip_4:
    cmp	r4, #3
    bne	.L_skip_8
    movs	r1, #16
    add	r0, r2, #0
    orr	r0, r1
    strb	r0, [r5, #16]
    movs	r0, #15
    ldrb	r2, [r5, #19]
    and	r0, r2
    strb	r0, [r5, #19]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #20]
    and	r0, r1
    strb	r0, [r5, #20]
    b	.L_skip_9
.L_skip_8:
    cmp	r4, #1
    bne	.L_skip_7
    ldr	r4, =SaveData
    ldrh	r1, [r5, #10]
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r4
    movs	r1, #4
    ldrb	r2, [r0, #4]
    orr	r1, r2
    strb	r1, [r0, #4]
    ldrh	r0, [r5, #10]
    movs	r1, #1
    bl	AddCopiesToTrunk
    ldr	r0, =DuelPoints - SaveData
    add	r4, r4, r0
    ldr	r0, [r4, #0]
    ldr	r1, [r5, #12]
    sub	r0, r0, r1
    str	r0, [r4, #0]
    bl	UpdateHeadChecksum
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r4, =ScreenWork
    movs	r0, #15
    ldrb	r1, [r4, #17]
    and	r0, r1
    cmp	r0, #2
    beq	.L_skip_9
    ldr	r0, =SysState
    movs	r2, #232
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    ldrh	r0, [r0, #28]
    cmp	r6, r0
    beq	.L_skip_9
    cmp	r6, #1
    beq	.L_skip_10
    cmp	r6, #2
    beq	.L_skip_11
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    bl	F_080C47B8
    movs	r0, #64
    ldrb	r1, [r4, #16]
    orr	r0, r1
    b	.L_skip_12
.L_skip_11:
    bl	F_080C4800
    movs	r0, #65
    neg	r0, r0
    ldrb	r2, [r4, #16]
    and	r0, r2
.L_skip_12:
    strb	r0, [r4, #16]
.L_skip_9:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
