.file "_F_08098FA4.S"
.thumb
F_08098FA4:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    lsl	r1, r1, #24
    lsr	r5, r1, #24
    lsl	r2, r2, #24
    lsr	r7, r2, #24
    ldr	r3, =DuelFieldState
    ldrh	r0, [r3, #10]
    add	r6, r3, #0
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    cmp	r5, #0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r5, #28
    bls	.L_skip_5
    movs	r5, #1
.L_skip_5:
    ldrh	r1, [r6, #28]
    lsl	r0, r1, #20
    lsr	r0, r0, #20
    ldr	r3, =0x00000F7F
    and	r3, r0
    movs	r0, #128
    orr	r3, r0
    ldr	r4, =0xFFFFF000
    add	r2, r4, #0
    and	r2, r1
    orr	r2, r3
    movs	r0, #248
    lsl	r0, r0, #4
    and	r3, r0
    movs	r1, #127
    and	r1, r5
    orr	r1, r3
    and	r2, r4
    orr	r2, r1
    movs	r0, #255
    and	r1, r0
    movs	r0, #15
    and	r0, r7
    lsl	r0, r0, #8
    orr	r1, r0
    and	r2, r4
    orr	r2, r1
    strh	r2, [r6, #28]
    movs	r2, #224
    lsl	r2, r2, #2
    add	r0, r5, #0
    add	r1, r7, #0
    movs	r3, #12
    bl	LoadDuelistPortraitAt
    ldr	r0, =table_17D6F88
    bl	AskQuestion
    ldr	r1, =PromptState
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldrh	r0, [r6, #10]
    add	r0, #1
    strh	r0, [r6, #10]
.L_loop:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    bl	OpenQuestion
    cmp	r0, #0
    beq	.L_loop
    ldr	r1, =DuelFieldState
    ldrh	r0, [r1, #10]
    add	r0, #1
    strh	r0, [r1, #10]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    add	r0, r4, #0
    bl	F_08098AAC
    ldr	r0, =VRAM + 0xD800
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r1, =DuelFieldState
    ldrh	r0, [r1, #10]
    add	r0, #1
    strh	r0, [r1, #10]
.L_case_4:
    ldr	r4, =DuelFieldState
    ldrh	r3, [r4, #28]
    lsl	r2, r3, #20
    lsr	r1, r2, #20
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    movs	r0, #127
    and	r0, r1
    lsr	r1, r2, #28
    movs	r2, #224
    lsl	r2, r2, #2
    movs	r3, #12
    bl	LoadDuelistPortraitAt
    ldrh	r2, [r4, #28]
    lsl	r0, r2, #20
    lsr	r0, r0, #20
    ldr	r1, =0x00000F7F
    and	r1, r0
    movs	r0, #128
    orr	r1, r0
    ldr	r0, =~DuelFieldState_unk_1C_0_MASK
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #28]
.L_skip_6:
    bl	DrawQuestionSprites
    ldrh	r1, [r4, #12]
    cmp	r1, #1
    beq	.L_skip_7
    cmp	r1, #1
    bgt	.L_skip_8
    cmp	r1, #0
    beq	.L_skip_9
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    cmp	r1, #2
    beq	.L_skip_11
    cmp	r1, #3
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    b	.L_skip_10
.L_skip_9:
    ldrb	r3, [r4, #29]
    movs	r0, #16
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_14
    ldrh	r1, [r4, #32]
    lsl	r0, r1, #24
    lsr	r5, r0, #24
    lsr	r6, r1, #8
    ldrb	r2, [r4, #30]
    ldrh	r0, [r4, #30]
    lsr	r1, r0, #8
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #1
    add	r0, #42
    cmp	r6, r0
    beq	.L_skip_15
    add	r5, #8
    cmp	r5, #223
    ble	.L_skip_16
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
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    add	r5, #8
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #1
    add	r0, #80
    cmp	r5, r0
    ble	.L_skip_16
    movs	r0, #17
    neg	r0, r0
    and	r0, r3
    strb	r0, [r4, #29]
.L_skip_16:
    ldr	r0, =REG_WIN0H
    lsl	r1, r5, #24
    lsr	r1, r1, #24
    movs	r3, #160
    lsl	r3, r3, #7
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
.L_skip_17:
    ldr	r2, =DuelFieldState
    lsl	r1, r5, #24
    lsr	r1, r1, #24
    lsl	r0, r6, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #32]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    movs	r0, #1
    strh	r0, [r4, #12]
    b	.L_skip_10
.L_skip_7:
    ldr	r2, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r0, r2, r3
    ldrh	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_18
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r2, r0
    sub	r0, #70
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
.L_skip_18:
    movs	r0, #2
    strh	r0, [r4, #12]
    b	.L_skip_10
    .ltorg
.L_skip_11:
    add	r0, r5, #0
    ldrb	r1, [r4, #29]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    movs	r0, #1
    bl	SetUpDuelTextBox
    movs	r0, #127
    ldrb	r2, [r4, #29]
    and	r0, r2
    strb	r0, [r4, #29]
.L_skip_19:
    ldrb	r1, [r4, #29]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    movs	r0, #65
    neg	r0, r0
    and	r0, r1
    strb	r0, [r4, #29]
    ldrh	r0, [r4, #12]
    add	r0, #1
    strh	r0, [r4, #12]
    b	.L_skip_10
.L_skip_13:
    movs	r0, #32
    ldrb	r3, [r4, #29]
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    beq	.L_skip_20
    movs	r0, #0
    bl	SetUpDuelTextBox
    ldrh	r0, [r4, #10]
    add	r0, #1
    strh	r0, [r4, #10]
    b	.L_skip_10
.L_skip_20:
    ldr	r0, [r4, #36]
    bl	F_08098AAC
    ldr	r0, =VRAM + 0xD800
    movs	r1, #0
    bl	DrawTextOnBg
    strh	r5, [r4, #12]
.L_skip_10:
    ldr	r2, =DuelFieldState
    ldrh	r3, [r2, #30]
    sub	r0, r3, #1
    lsl	r0, r0, #16
    movs	r1, #131
    lsl	r1, r1, #19
    cmp	r0, r1
    bls	.L_skip_21
    b	.L_loop
.L_skip_21:
    movs	r0, #16
    ldrb	r2, [r2, #29]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_22
    b	.L_loop
.L_skip_22:
    lsr	r2, r3, #8
    lsl	r0, r2, #3
    sub	r0, r0, r2
    lsl	r4, r0, #1
    add	r5, r4, #0
    add	r5, #44
    lsl	r1, r3, #24
    lsr	r1, r1, #24
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #1
    add	r1, r0, #0
    add	r1, #85
    cmp	r2, #3
    bls	.L_skip_23
    add	r0, r4, #0
    add	r0, #40
    lsl	r3, r0, #16
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    lsl	r3, r5, #16
.L_skip_24:
    orr	r3, r1
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r2, #12
    ldrh	r0, [r0, #0]
    and	r2, r0
    lsr	r2, r2, #2
    add	r2, #212
    add	r0, r3, #0
    movs	r1, #0
    bl	AddOamEntry
    b	.L_loop
    .ltorg
.L_case_5:
    bl	CloseQuestion
    cmp	r0, #0
    bne	.L_skip_25
    b	.L_loop
.L_skip_25:
    ldr	r1, =DuelFieldState
    ldr	r0, =~DuelFieldState_unk_1C_0_MASK
    ldrh	r2, [r1, #28]
    and	r0, r2
    strh	r0, [r1, #28]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r1, #26]
    and	r0, r3
    strb	r0, [r1, #26]
    ldrh	r0, [r1, #10]
    add	r0, #1
    strh	r0, [r1, #10]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x00009FFF
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #0
    strh	r0, [r3, #10]
    strh	r0, [r3, #12]
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
