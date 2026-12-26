.file "_F_0809A588.S"
.thumb
F_0809A588:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r2, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r2, r1
    ldrh	r4, [r0, #0]
    movs	r6, #0
    ldr	r1, =DuelFieldState
    ldrh	r3, [r1, #4]
    movs	r0, #32
    and	r0, r3
    add	r5, r2, #0
    add	r7, r1, #0
    ldr	r2, =DuelState
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =PromptState
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #128
    lsl	r0, r0, #1
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #16
    ldrb	r1, [r2, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
.L_skip:
    movs	r0, #32
    ldrb	r1, [r2, #31]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
.L_skip_2:
    movs	r6, #1
.L_skip_3:
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    cmp	r0, #6
    bls	.L_skip_4
    b	.L_return
.L_skip_4:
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
    .word .L_case_6
    .word .L_case_7
.L_case:
    movs	r0, #6
    ldrb	r2, [r7, #3]
    and	r0, r2
    cmp	r0, #4
    bne	.L_skip_5
    bl	StartFieldViewScroll
    ldr	r1, =FieldView
    movs	r0, #1
    ldrb	r2, [r1, #10]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =0xFFFFFE01
    ldrh	r4, [r7, #0]
    and	r0, r4
    movs	r1, #8
    b	.L_skip_6
    .ltorg
.L_skip_5:
    cmp	r6, #0
    bne	.L_skip_7
    b	.L_return
.L_skip_7:
    movs	r2, #128
    lsl	r2, r2, #2
    add	r0, r4, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r1, =DuelFieldState
    add	r0, r2, #0
    ldrh	r1, [r1, #4]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    bl	JumpFieldCursor
.L_skip_8:
    movs	r1, #129
    lsl	r1, r1, #1
    add	r0, r1, #0
    add	r1, r4, #0
    and	r1, r0
    movs	r0, #128
    lsl	r0, r0, #1
    cmp	r1, r0
    bne	.L_skip_9
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    ldr	r1, =PromptState
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    ldr	r0, =DuelFieldState
    ldr	r1, =0xFFFFFE01
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #2
    b	.L_skip_10
    .ltorg
.L_skip_9:
    movs	r0, #8
    and	r4, r0
    cmp	r4, #0
    bne	.L_skip_11
    b	.L_return
.L_skip_11:
    ldr	r1, =DuelState
    movs	r0, #32
    ldrb	r1, [r1, #31]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    b	.L_return
.L_skip_12:
    ldr	r0, =SysState
    movs	r4, #130
    lsl	r4, r4, #2
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r0, #3
    beq	.L_skip_13
    cmp	r0, #3
    bgt	.L_skip_14
    cmp	r0, #2
    beq	.L_skip_15
    ldr	r7, =DuelFieldState
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r7, =DuelFieldState
    cmp	r0, #5
    bne	.L_skip_16
.L_skip_15:
    ldr	r0, =DuelFieldState
    ldr	r1, =0xFFFFFE01
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #10
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, =DuelFieldState
    ldr	r1, =0xFFFFFE01
    ldrh	r4, [r0, #0]
    and	r1, r4
    movs	r2, #12
.L_skip_17:
    orr	r1, r2
    strh	r1, [r0, #0]
    add	r7, r0, #0
.L_skip_16:
    movs	r0, #0
    strh	r0, [r7, #10]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    add	r3, r5, #0
    movs	r0, #130
    lsl	r0, r0, #2
    add	r0, r0, r3
    mov	r8, r0
    movs	r0, #8
    mov	r1, r8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_18
    ldr	r1, =ActionQueue
    movs	r0, #128
    lsl	r0, r0, #8
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    movs	r0, #16
    ldrb	r2, [r2, #1]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_20
    b	.L_skip_19
.L_skip_20:
    ldr	r0, =PromptState
    movs	r2, #1
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #0
    beq	.L_skip_21
    b	.L_skip_19
.L_skip_21:
    movs	r4, #165
    lsl	r4, r4, #1
    add	r1, r3, r4
    movs	r3, #128
    lsl	r3, r3, #1
    add	r0, r3, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_22
    ldrb	r1, [r7, #3]
    lsl	r0, r1, #29
    lsr	r0, r0, #30
    add	r0, #1
    strh	r0, [r7, #10]
    cmp	r0, #2
    bls	.L_skip_23
    strh	r2, [r7, #10]
.L_skip_23:
    ldr	r0, =0xFFFFFE01
    ldrh	r2, [r7, #0]
    and	r0, r2
    movs	r1, #6
.L_skip_6:
    orr	r0, r1
    strh	r0, [r7, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    movs	r4, #163
    lsl	r4, r4, #1
    add	r1, r5, r4
    add	r0, r3, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_24
    b	.L_return
.L_skip_24:
    movs	r1, #169
    lsl	r1, r1, #1
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #10
    bhi	.L_skip_25
    b	.L_return
.L_skip_25:
    bl	GetCursorPlace
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	GetCardAtPlace
    add	r5, r0, #0
    cmp	r5, #255
    bne	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    movs	r6, #0
    movs	r0, #127
    add	r1, r4, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_28
    cmp	r1, #5
    bgt	.L_skip_29
    cmp	r1, #0
    beq	.L_skip_28
    b	.L_skip_27
.L_skip_29:
    cmp	r1, #10
    beq	.L_skip_28
    cmp	r1, #15
    beq	.L_skip_30
    b	.L_skip_27
.L_skip_30:
    movs	r1, #128
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_31
    movs	r0, #1
    bl	IsHandRevealed
    cmp	r0, #0
    beq	.L_skip_32
    movs	r6, #1
.L_skip_32:
    movs	r0, #7
    mov	r2, r8
    ldrb	r2, [r2, #0]
    and	r0, r2
    cmp	r0, #3
    bne	.L_skip_33
    movs	r6, #1
.L_skip_33:
    cmp	r6, #0
    beq	.L_skip_27
.L_skip_31:
    ldr	r0, =DuelFieldState
    strh	r5, [r0, #46]
    ldr	r1, =0xFFFFFE01
    ldrh	r4, [r0, #0]
    and	r1, r4
    b	.L_skip_34
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    movs	r1, #128
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_35
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_36
    movs	r6, #1
.L_skip_36:
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip_37
    movs	r6, #1
.L_skip_37:
    cmp	r6, #0
    beq	.L_skip_27
.L_skip_35:
    ldr	r0, =DuelFieldState
    strh	r5, [r0, #46]
    ldr	r1, =0xFFFFFE01
    ldrh	r2, [r0, #0]
    and	r1, r2
.L_skip_34:
    movs	r2, #4
.L_skip_10:
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldrh	r0, [r7, #46]
    bl	ShowCardText
    cmp	r0, #0
    beq	.L_return
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r7, #0]
    and	r0, r1
    strh	r0, [r7, #0]
    b	.L_return
    .ltorg
.L_case_4:
    ldrh	r0, [r7, #10]
    bl	ChangeFieldLayout
    cmp	r0, #0
    beq	.L_return
.L_skip_19:
    ldr	r0, =0xFFFFFE01
    ldrh	r2, [r7, #0]
    and	r0, r2
    strh	r0, [r7, #0]
    b	.L_return
    .ltorg
.L_case_5:
    bl	ScrollFieldView
    b	.L_skip_38
.L_case_6:
    bl	RunDuelMenu
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =DuelFieldState
    ldr	r0, =0xFFFFFE01
    ldrh	r2, [r1, #0]
    and	r0, r2
    b	.L_skip_39
    .ltorg
.L_case_7:
    bl	RunPuzzleDuelMenu
.L_skip_38:
    cmp	r0, #0
    beq	.L_return
.L_skip_27:
    ldr	r1, =DuelFieldState
    ldr	r0, =0xFFFFFE01
    ldrh	r4, [r1, #0]
    and	r0, r4
.L_skip_39:
    strh	r0, [r1, #0]
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
