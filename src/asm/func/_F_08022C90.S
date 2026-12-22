.file "_F_08022C90.S"
.thumb
F_08022C90:
    push	{r4, r5, r6, r7, lr}
    ldr	r1, =Duelist
    ldr	r2, =0x00005634
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #9
    lsr	r0, r0, #24
    add	r5, r1, #0
    cmp	r0, #5
    bls	.L_skip
    b	.L_case_5
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    ldr	r0, =UnkRam_02019EE0
    ldrh	r1, [r0, #4]
    ldrh	r2, [r0, #6]
    ldrh	r3, [r0, #8]
    movs	r0, #27
    bl	DrawDialogueText
    movs	r0, #28
    movs	r1, #0
    bl	QueueActionParam
    ldr	r0, =UnkRam_02020C88
    ldrb	r1, [r0, #6]
    movs	r0, #12
    and	r0, r1
    cmp	r0, #12
    bne	.L_skip_2
    lsl	r1, r1, #30
    lsr	r1, r1, #30
    movs	r0, #31
    bl	QueueActionParam
.L_skip_2:
    ldr	r2, =Duelist
    ldr	r0, =0x00005634
    add	r2, r2, r0
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    .hword 0x4906
    movs	r2, #130
    lsl	r2, r2, #2
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r0, #3
    beq	.L_skip_4
    cmp	r0, #3
    bgt	.L_skip_5
    cmp	r0, #2
    beq	.L_skip_6
    b	.L_skip_7
    lsl	r0, r0, #1
    lsl	r0, r0, #12
.L_skip_5:
    cmp	r0, #4
    beq	.L_skip_8
    b	.L_skip_7
.L_skip_6:
    ldr	r2, =0x0000020A
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #SCRIPTED_DUEL
    bne	.L_skip_7
    ldr	r0, =0x00005634
    add	r2, r5, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =0x00005636
    add	r1, r5, r2
    ldr	r0, =0xFFFF807F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r2, =UnkRam_02019EE0
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #22
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_3
    .ltorg
.L_skip_4:
    ldr	r0, =0x00005634
    add	r2, r5, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #10
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =0x00005636
    add	r1, r5, r2
    ldr	r0, =0xFFFF807F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    b	.L_skip_3
    .ltorg
.L_skip_8:
    ldr	r0, [pc, #28]
    add	r2, r5, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #11
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =0x00005636
    add	r1, r5, r2
    ldr	r0, =0xFFFF807F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    b	.L_skip_3
    ldrsb	r4, [r6, r0]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, [pc, #24]
    add	r3, r5, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_3
    ldrsb	r4, [r6, r0]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    .hword 0x4912
    add	r4, r5, r1
    movs	r6, #2
    add	r0, r6, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r1, =0x00008024
.L_skip_9:
    add	r0, r1, #0
    bl	QueueAction
    add	r0, r6, #0
    ldrb	r4, [r4, #0]
    and	r0, r4
    movs	r1, #36
    cmp	r0, #0
    bne	.L_skip_10
    ldr	r1, =0x00008024
.L_skip_10:
    add	r0, r1, #0
    bl	QueueAction
    ldr	r0, =0x00005634
    add	r3, r5, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_3
    .hword 0x0000
    ldrsb	r6, [r5, r0]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    .hword 0x4914
    add	r4, r5, r1
    movs	r6, #2
    add	r0, r6, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    movs	r1, #37
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r1, =0x00008025
.L_skip_11:
    add	r0, r1, #0
    movs	r1, #0
    movs	r2, #5
    bl	QueueActionParams
    add	r0, r6, #0
    ldrb	r4, [r4, #0]
    and	r0, r4
    movs	r1, #37
    cmp	r0, #0
    bne	.L_skip_12
    ldr	r1, =0x00008025
.L_skip_12:
    add	r0, r1, #0
    movs	r1, #0
    movs	r2, #5
    bl	QueueActionParams
    ldr	r0, =0x00005634
    add	r3, r5, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_3
    .hword 0x0000
    ldrsb	r6, [r5, r0]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    .hword 0x490E
    add	r7, r5, r1
    ldrh	r2, [r7, #0]
    lsl	r4, r2, #17
    lsr	r4, r4, #24
    ldr	r0, =SysState
    ldr	r1, =SysState_unk_20A
    add	r6, r0, r1
    ldrh	r0, [r6, #0]
    bl	F_0807A084
    cmp	r4, r0
    bge	.L_skip_13
    ldrh	r0, [r6, #0]
    ldrh	r4, [r7, #0]
    lsl	r1, r4, #17
    lsr	r3, r1, #24
    add	r3, #1
    movs	r2, #255
    and	r3, r2
    lsl	r3, r3, #7
    ldr	r2, =0xFFFF807F
    and	r2, r4
    orr	r2, r3
    strh	r2, [r7, #0]
    lsr	r1, r1, #24
    bl	F_0807A33C
    b	.L_skip_3
    .hword 0x0000
    ldrsb	r6, [r6, r0]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r2, [pc, #112]
    add	r1, r5, r2
    movs	r0, #1
    strh	r0, [r1, #0]
    ldr	r0, =0x00005634
    add	r2, r5, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #9
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =0xFFFF807F
    ldrh	r1, [r7, #0]
    and	r0, r1
    strh	r0, [r7, #0]
    movs	r4, #0
.L_loop:
    movs	r0, #11
    add	r1, r4, #0
    mul	r1, r0
    ldr	r2, =0x0000561A
    add	r0, r5, r2
    add	r3, r1, r0
    ldrb	r2, [r3, #0]
    add	r0, r2, #0
    cmp	r0, #255
    beq	.L_skip_14
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_14
    ldrb	r1, [r3, #0]
    movs	r0, #34
    bl	QueueActionParam
.L_skip_14:
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop
    movs	r0, #30
    bl	QueueAction
    movs	r0, #1
    b	.L_return
    ldrsb	r4, [r5, r0]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =SysState
    movs	r1, #130
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r0, #5
    bne	.L_skip_15
    ldr	r0, =str_begin_the_practical_exam
    bl	ExamDialogueShow
.L_skip_15:
    movs	r0, #30
    bl	QueueAction
    ldr	r4, =UnkRam_02019EE0
    movs	r2, #1
    ldrb	r0, [r4, #0]
    and	r2, r0
    cmp	r2, #0
    beq	.L_skip_16
    ldr	r2, =Duelist
    ldr	r1, =0x00005634
    add	r3, r2, r1
    ldr	r0, [r3, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r0, =0x00005636
    add	r2, r2, r0
    ldr	r0, =0xFFFF807F
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =0xFFFFFE01
    ldrh	r2, [r4, #0]
    and	r0, r2
    movs	r1, #22
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r1, [pc, #16]
    ldr	r0, =0x0000562E
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_18
    movs	r0, #1
    b	.L_return
    movs	r2, #80
    lsl	r2, r0, #8
    .ltorg
.L_skip_18:
    ldr	r0, =UnkRam_02019EF0
    strb	r2, [r0, #0]
    strb	r2, [r0, #1]
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r4, #0]
    and	r0, r1
    movs	r1, #16
.L_skip_17:
    orr	r0, r1
    strh	r0, [r4, #0]
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
