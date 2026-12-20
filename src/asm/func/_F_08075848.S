.file "_F_08075848.S"
.thumb
F_08075848:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #24
    ldr	r0, =UnkRam_02019EF0
    ldrb	r1, [r0, #3]
    add	r3, r0, #0
    cmp	r1, #2
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r1, #2
    bgt	.L_skip_3
    cmp	r1, #0
    beq	.L_skip_4
    cmp	r1, #1
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_7
    .ltorg
.L_skip_3:
    cmp	r1, #20
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    cmp	r1, #20
    bgt	.L_skip_10
    cmp	r1, #10
    bne	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    b	.L_skip_7
.L_skip_10:
    cmp	r1, #100
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    b	.L_skip_7
.L_skip_4:
    bl	F_08071AF8
    mov	r0, sp
    bl	F_08071BA0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    bl	F_08071B84
    movs	r7, #255
    ldr	r4, =UnkRam_0201A610
    movs	r0, #1
    add	r1, r4, #0
    bl	F_08074C20
    strh	r0, [r4, #32]
    movs	r6, #0
    cmp	r6, r0
    bge	.L_skip_15
    movs	r0, #32
    add	r0, r0, r4
    mov	r9, r0
    add	r5, r4, #0
.L_loop:
    bl	F_08071AF8
    ldrh	r0, [r5, #0]
    bl	F_080757BC
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_16
    add	r4, sp, #12
    add	r0, r4, #0
    bl	F_08071BA0
    cmp	r0, #0
    beq	.L_skip_16
    ldr	r1, [sp, #12]
    lsl	r1, r1, #9
    ldr	r0, [sp, #0]
    lsl	r0, r0, #9
    cmp	r1, r0
    ble	.L_skip_17
    mov	r1, sp
    add	r0, r4, #0
    ldmia	r0!, {r2, r3, r7}
    stmia	r1!, {r2, r3, r7}
    ldrh	r7, [r5, #0]
.L_skip_17:
    ldrh	r1, [r4, #2]
    lsl	r1, r1, #22
    lsr	r1, r1, #29
    mov	r0, sp
    ldrh	r0, [r0, #2]
    lsl	r0, r0, #22
    lsr	r0, r0, #29
    cmp	r1, r0
    ble	.L_skip_18
    mov	r1, sp
    add	r0, r4, #0
    ldmia	r0!, {r2, r3, r7}
    stmia	r1!, {r2, r3, r7}
    ldrh	r7, [r5, #0]
.L_skip_18:
    ldrb	r1, [r4, #3]
    lsl	r1, r1, #27
    lsr	r1, r1, #29
    mov	r0, sp
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r1, r0
    bge	.L_skip_16
    mov	r1, sp
    add	r0, r4, #0
    ldmia	r0!, {r2, r3, r4}
    stmia	r1!, {r2, r3, r4}
    ldrh	r7, [r5, #0]
.L_skip_16:
    bl	F_08071B84
    add	r5, #2
    add	r6, #1
    mov	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    blt	.L_loop
.L_skip_15:
    lsl	r0, r7, #24
    lsr	r0, r0, #24
    cmp	r0, #255
    beq	.L_skip_19
    ldr	r1, =UnkRam_0201A634
    add	r0, r7, #0
    bl	F_080750A0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r1, =UnkRam_02019EF0
    ldrb	r0, [r1, #3]
    add	r0, #1
    strb	r0, [r1, #3]
    b	.L_skip_20
    .ltorg
.L_skip_19:
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_21
    ldr	r0, =UnkRam_02019EF0
    movs	r2, #0
    movs	r1, #100
    strb	r1, [r0, #2]
    strb	r2, [r0, #3]
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    ldr	r0, =UnkRam_02019EF0
    ldrb	r1, [r0, #2]
    add	r1, #1
    strb	r1, [r0, #2]
    mov	r2, r8
    strb	r2, [r0, #3]
    strb	r2, [r0, #4]
    strb	r2, [r0, #5]
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r1, =UnkRam_0201A550
    add	r0, r1, #0
    add	r0, #228
    ldrb	r0, [r0, #0]
    sub	r0, #1
    add	r2, r1, #0
    cmp	r0, #8
    bls	.L_skip_22
    b	.L_skip_2
.L_skip_22:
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
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
.L_case:
    add	r5, r2, #0
    add	r5, #229
    ldrb	r1, [r5, #0]
    ldr	r2, =0x00FFFFFF
    movs	r0, #1
    movs	r3, #1
    bl	RecordMonsterReposition
    ldr	r0, =SysState
    movs	r3, #130
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldrb	r0, [r5, #0]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #2
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    ldr	r1, =UnkRam_02019EF0
    movs	r0, #100
    strb	r0, [r1, #3]
    b	.L_skip_20
    .ltorg
.L_case_2:
    add	r5, r2, #0
    add	r5, #229
    ldrb	r1, [r5, #0]
    add	r2, #232
    movs	r4, #255
    lsl	r4, r4, #8
    add	r0, r4, #0
    ldrb	r2, [r2, #0]
    orr	r2, r0
    ldr	r0, =0xFFFF0000
    orr	r2, r0
    movs	r0, #1
    movs	r3, #1
    bl	RecordMonsterReposition
    ldr	r0, =SysState
    movs	r7, #130
    lsl	r7, r7, #2
    add	r0, r0, r7
    b	.L_skip_23
    .ltorg
.L_case_3:
    add	r5, r2, #0
    add	r5, #229
    ldrb	r1, [r5, #0]
    add	r3, r2, #0
    add	r3, #232
    add	r0, r2, #0
    add	r0, #234
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #8
    ldrb	r3, [r3, #0]
    orr	r2, r3
    ldr	r0, =0xFFFF0000
    orr	r2, r0
    movs	r0, #1
    movs	r3, #1
    bl	RecordMonsterReposition
    ldr	r0, =SysState
    movs	r1, #130
    lsl	r1, r1, #2
    add	r0, r0, r1
.L_skip_23:
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldrb	r0, [r5, #0]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #2
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_loop_4:
    movs	r0, #1
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    bl	CleanupCardActions
    movs	r6, #0
    ldr	r1, =UnkRam_0201A550
    add	r2, r1, #0
    add	r2, #231
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #25
    lsr	r0, r0, #28
    cmp	r6, r0
    bge	.L_skip_25
    add	r4, r1, #0
    add	r5, r4, #0
    add	r5, #229
    add	r7, r2, #0
.L_loop_2:
    lsl	r1, r6, #1
    add	r0, r4, #0
    add	r0, #232
    add	r1, r1, r0
    ldrb	r0, [r1, #0]
    ldrh	r1, [r1, #0]
    lsr	r1, r1, #8
    cmp	r1, #13
    beq	.L_skip_26
    cmp	r1, #14
    bne	.L_skip_27
    ldrb	r2, [r5, #0]
    ldr	r1, =0x00008002
    bl	SendCardToGraveyard
    b	.L_skip_27
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    ldrb	r2, [r5, #0]
    ldr	r1, =0x00008081
    bl	SendCardToGraveyard
.L_skip_27:
    add	r6, #1
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #28
    cmp	r6, r0
    blt	.L_loop_2
.L_skip_25:
    bl	ProcessCardActions
    ldr	r1, =UnkRam_02019EF0
    ldrb	r0, [r1, #3]
    add	r0, #1
    strb	r0, [r1, #3]
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    bl	CleanupCardActions
    movs	r6, #0
    ldr	r1, =UnkRam_0201A550
    add	r2, r1, #0
    add	r2, #231
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #25
    lsr	r0, r0, #28
    cmp	r6, r0
    bge	.L_skip_28
    add	r7, r1, #0
    ldr	r4, =Duelist
    mov	sl, r4
    movs	r0, #229
    add	r0, r0, r7
    mov	r9, r0
    mov	r8, r2
.L_loop_3:
    lsl	r1, r6, #1
    add	r0, r7, #0
    add	r0, #232
    add	r1, r1, r0
    ldrb	r4, [r1, #0]
    ldrh	r1, [r1, #0]
    lsr	r5, r1, #8
    mov	r1, r9
    ldrb	r3, [r1, #0]
    movs	r1, #127
    add	r2, r3, #0
    add	r0, r2, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    cmp	r1, #14
    beq	.L_skip_29
    ldr	r0, =CARD_ARCHLORD_ZERATO
    cmp	r1, r0
    bne	.L_skip_30
.L_skip_29:
    add	r2, r3, #0
    add	r0, r4, #0
    ldr	r1, =0x00008081
    bl	SendCardToGraveyard
    b	.L_skip_31
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    cmp	r5, #13
    beq	.L_skip_32
    cmp	r5, #14
    bne	.L_skip_31
    add	r2, r3, #0
    add	r0, r4, #0
    ldr	r1, =0x00008002
    bl	SendCardToGraveyard
    b	.L_skip_31
    .ltorg
.L_skip_32:
    add	r2, r3, #0
    add	r0, r4, #0
    ldr	r1, =0x00008001
    bl	SendCardToGraveyard
.L_skip_31:
    add	r6, #1
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #25
    lsr	r0, r0, #28
    cmp	r6, r0
    blt	.L_loop_3
.L_skip_28:
    bl	ProcessCardActions
    ldr	r1, =UnkRam_02019EF0
    ldrb	r0, [r1, #3]
    add	r0, #1
    strb	r0, [r1, #3]
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    movs	r0, #10
    strb	r0, [r3, #3]
    b	.L_skip_20
.L_case_5:
    movs	r0, #20
    strb	r0, [r3, #3]
    b	.L_skip_20
.L_case_6:
    movs	r0, #20
    strb	r0, [r3, #3]
    b	.L_skip_20
.L_case_9:
    movs	r0, #10
    strb	r0, [r3, #3]
    b	.L_skip_20
.L_skip_2:
    ldr	r5, =UnkRam_0201A550
    add	r5, #229
    ldrb	r1, [r5, #0]
    movs	r0, #1
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    movs	r0, #0
    bl	F_08061574
    ldr	r0, =SysState
    movs	r4, #130
    lsl	r4, r4, #2
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldrb	r0, [r5, #0]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #3
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    ldr	r1, =UnkRam_02019EF0
    movs	r0, #100
    strb	r0, [r1, #3]
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r3, =Duelist
    ldr	r0, =UnkRam_0201A550
    add	r5, r0, #0
    add	r5, #230
    movs	r1, #127
    ldrb	r2, [r5, #0]
    add	r0, r2, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    movs	r1, #127
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_33
    cmp	r1, #15
    beq	.L_skip_34
    b	.L_loop_4
.L_skip_34:
    movs	r0, #5
    bl	F_080086EC
    ldr	r0, =SysState
    movs	r7, #130
    lsl	r7, r7, #2
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldrb	r0, [r5, #0]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #5
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    ldrb	r4, [r5, #0]
    movs	r0, #1
    bl	F_08011120
    movs	r1, #63
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0x00009408
    orr	r1, r0
    add	r0, r4, #0
    bl	F_080188AC
    movs	r0, #1
    bl	F_08061574
    b	.L_skip_35
    .ltorg
.L_skip_33:
    movs	r0, #7
    bl	F_080086EC
    ldr	r0, =SysState
    movs	r1, #130
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldrb	r0, [r5, #0]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #7
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    ldr	r0, =0x0000803A
    ldrb	r1, [r5, #0]
    bl	QueueActionParam
.L_skip_35:
    ldr	r1, =UnkRam_0201A550
    add	r1, #230
    ldr	r0, =0x80400000
    ldrb	r1, [r1, #0]
    orr	r0, r1
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    ldr	r1, =UnkRam_02019EF0
    movs	r0, #100
    strb	r0, [r1, #3]
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r3, =Duelist
    ldr	r0, =UnkRam_0201A550
    add	r6, r0, #0
    add	r6, #230
    ldrb	r5, [r6, #0]
    movs	r1, #127
    add	r4, r5, #0
    add	r2, r4, #0
    add	r0, r2, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    movs	r1, #127
    and	r1, r0
    cmp	r1, #10
    beq	.L_skip_36
    cmp	r1, #10
    bgt	.L_skip_37
    cmp	r1, #5
    beq	.L_skip_38
    b	.L_skip_39
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_37:
    cmp	r1, #15
    bne	.L_skip_39
    movs	r0, #5
    bl	F_080086EC
    ldr	r0, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldrb	r0, [r6, #0]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #5
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    ldrb	r4, [r6, #0]
    movs	r0, #1
    bl	F_08011120
    movs	r1, #63
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0x00009408
    orr	r1, r0
    add	r0, r4, #0
    bl	F_080188AC
    movs	r0, #1
    bl	F_08061574
    b	.L_skip_40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_38:
    ldr	r0, =0x0000803A
    add	r1, r5, #0
    bl	QueueActionParam
    movs	r0, #7
    bl	F_080086EC
    ldr	r0, =SysState
    movs	r3, #130
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldrb	r0, [r6, #0]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #7
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_skip_40:
    ldr	r0, =0x80400000
    ldrb	r6, [r6, #0]
    orr	r0, r6
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_39
    .ltorg
.L_skip_36:
    ldr	r0, =0x80C00000
    orr	r0, r4
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
.L_skip_39:
    ldr	r1, =UnkRam_02019EF0
    movs	r0, #100
    strb	r0, [r1, #3]
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    movs	r0, #0
    strb	r0, [r3, #3]
    b	.L_skip_24
.L_skip_7:
    ldrb	r0, [r3, #2]
    add	r0, #1
    movs	r1, #0
    strb	r0, [r3, #2]
    strb	r1, [r3, #3]
.L_skip_20:
    movs	r0, #0
.L_skip_24:
    add	sp, #24
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
