.file "screenRouterDispatch.S"
.thumb
ScreenRouterDispatch:
    push	{r4, r5, r6, lr}
    ldr	r1, .L_pool
    ldr	r0, .L_pool_2
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, .L_pool_3
    ldr	r2, .L_pool_4
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #22
    lsr	r1, r1, #24
    add	r6, r0, #0
    cmp	r1, #6
    bls	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    lsl	r0, r1, #2
    ldr	r1, .L_pool_5
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool:
    .word Duelist
.L_pool_2:
    .word 0x00005630
.L_pool_3:
    .word SysState
.L_pool_4:
    .word 0x0000022A
.L_pool_5:
    .word .L_jumptable
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    movs	r4, #0
    ldr	r0, .L_pool_6
    ldrb	r1, [r0, #6]
    lsl	r3, r1, #30
    movs	r2, #0
    add	r5, r0, #0
    cmp	r3, #0
    beq	.L_skip_4
    add	r1, r5, #0
.L_loop:
    ldrh	r0, [r1, #0]
    cmp	r0, #1
    beq	.L_skip_5
    cmp	r0, #2
    beq	.L_skip_6
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_6:
    .word UnkRam_02020C88
.L_skip_5:
    add	r2, #1
    b	.L_skip_7
.L_skip_6:
    sub	r2, #1
.L_skip_7:
    add	r1, #2
    add	r4, #1
    lsr	r0, r3, #30
    cmp	r4, r0
    blt	.L_loop
.L_skip_4:
    ldr	r0, .L_pool_7
    add	r3, r6, r0
    movs	r4, #31
    add	r1, r4, #0
    ldrb	r0, [r3, #0]
    and	r1, r0
    movs	r0, #96
    orr	r1, r0
    strb	r1, [r3, #0]
    cmp	r2, #0
    ble	.L_skip_8
    and	r1, r4
    movs	r0, #32
    orr	r1, r0
    strb	r1, [r3, #0]
.L_skip_8:
    cmp	r2, #0
    bge	.L_skip_9
    add	r0, r4, #0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r3, #0]
.L_skip_9:
    movs	r3, #0
    cmp	r2, #1
    ble	.L_skip_10
    movs	r3, #1
.L_skip_10:
    movs	r0, #1
    neg	r0, r0
    cmp	r2, r0
    bge	.L_skip_11
    movs	r3, #1
.L_skip_11:
    ldrb	r0, [r5, #6]
    lsl	r1, r0, #30
    lsl	r0, r0, #28
    lsr	r1, r1, #30
    lsr	r0, r0, #30
    cmp	r1, r0
    bne	.L_skip_12
    movs	r3, #1
.L_skip_12:
    cmp	r3, #0
    beq	.L_skip_13
    bl	F_08009EB0
    bl	F_08029430
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_7:
    .word 0x00000209
.L_skip_13:
    ldr	r0, .L_pool_8
    bl	QueueDuelCommandNoArgs
    ldr	r2, .L_pool_9
    add	r3, r6, r2
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_pool_10
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
.L_loop_2:
    movs	r0, #0
    b	.L_return
.L_pool_8:
    .word 0x0000F00A
.L_pool_9:
    .word 0x0000022A
.L_pool_10:
    .word 0xFFFFFC03
.L_case_2:
    ldr	r0, .L_pool_11
    bl	QueueDuelCommandNoArgs
    bl	OpenSideDeckEditor
    ldr	r1, .L_pool_12
    movs	r0, #63
    ldrb	r3, [r1, #31]
    and	r0, r3
    strb	r0, [r1, #31]
    add	r1, #32
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r2, .L_pool_13
    ldr	r3, .L_pool_14
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_pool_15
    and	r0, r3
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_11:
    .word 0x0000F00A
.L_pool_12:
    .word DuelState
.L_pool_13:
    .word SysState
.L_pool_14:
    .word 0x0000022A
.L_pool_15:
    .word 0xFFFFFC03
.L_case_3:
    ldr	r0, .L_pool_16
    movs	r1, #211
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_loop_2
    ldr	r0, .L_pool_17
    ldrb	r3, [r0, #31]
    lsr	r2, r3, #6
    add	r0, #32
    movs	r1, #3
    ldrb	r0, [r0, #0]
    and	r1, r0
    lsl	r0, r1, #2
    orr	r0, r2
    cmp	r0, #4
    bhi	.L_loop_2
    lsl	r0, r0, #2
    ldr	r1, .L_pool_18
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_pool_16:
    .word DuelEngine
.L_pool_17:
    .word DuelState
.L_pool_18:
    .word .L_jumptable_2
.L_jumptable_2:
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
.L_case_8:
    bl	FadeInCardList
    b	.L_skip_15
.L_case_9:
    bl	CardSelectionScreenMainLoop
    b	.L_skip_15
.L_case_10:
    bl	FadeOutCardList
    b	.L_skip_15
.L_case_11:
    bl	CloseCardList
.L_skip_15:
    cmp	r0, #0
    beq	.L_loop_2
    ldr	r4, .L_pool_19
    ldrb	r6, [r4, #31]
    lsr	r0, r6, #6
    add	r5, r4, #0
    add	r5, #32
    movs	r3, #3
    add	r1, r3, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r3
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r6
    orr	r0, r2
    strb	r0, [r4, #31]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r5, #0]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_19:
    .word DuelState
.L_case_12:
    ldr	r0, .L_pool_20
    bl	QueueDuelCommandNoArgs
    ldr	r2, .L_pool_21
    ldr	r0, .L_pool_22
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_pool_23
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_loop_2
.L_pool_20:
    .word 0x0000F00B
.L_pool_21:
    .word SysState
.L_pool_22:
    .word 0x0000022A
.L_pool_23:
    .word 0xFFFFFC03
.L_case_4:
    bl	InitDuelState
    bl	F_0800BF38
    ldr	r2, .L_pool_24
    ldr	r1, .L_pool_25
    add	r2, r2, r1
    movs	r0, #15
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #192
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, .L_pool_26
    ldr	r0, .L_pool_27
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_pool_28
    and	r0, r3
    b	.L_skip_14
.L_pool_24:
    .word DuelState
.L_pool_25:
    .word 0x00000437
.L_pool_26:
    .word SysState
.L_pool_27:
    .word 0x0000022A
.L_pool_28:
    .word 0xFFFFFC03
.L_case_5:
    bl	ShowDuelSettingPrompt
    cmp	r0, #0
    bne	.L_skip_16
    b	.L_loop_2
.L_skip_16:
    ldr	r2, .L_pool_29
    ldr	r1, .L_pool_30
    add	r2, r2, r1
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_pool_31
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_loop_2
.L_pool_29:
    .word SysState
.L_pool_30:
    .word 0x0000022A
.L_pool_31:
    .word 0xFFFFFC03
.L_case_6:
    bl	F_0800C090
    ldr	r0, .L_pool_32
    movs	r2, #211
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    blt	.L_skip_17
    b	.L_loop_2
.L_skip_17:
    ldr	r2, .L_pool_33
    ldr	r3, .L_pool_34
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_pool_35
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_loop_2
.L_pool_32:
    .word DuelEngine
.L_pool_33:
    .word SysState
.L_pool_34:
    .word 0x0000022A
.L_pool_35:
    .word 0xFFFFFC03
.L_case_7:
    bl	F_0800C090
    ldr	r0, .L_pool_36
    ldr	r1, .L_pool_37
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    cmp	r0, #2
    beq	.L_skip_18
    cmp	r0, #2
    bgt	.L_skip_19
    cmp	r0, #1
    beq	.L_skip_20
    b	.L_skip_21
.L_pool_36:
    .word Duelist
.L_pool_37:
    .word 0x0000562F
.L_skip_19:
    cmp	r0, #3
    beq	.L_skip_22
    b	.L_skip_21
.L_skip_20:
    ldr	r0, .L_pool_38
    ldr	r1, .L_pool_39
    ldrh	r2, [r0, #6]
    and	r1, r2
    movs	r3, #176
    lsl	r3, r3, #2
    b	.L_skip_23
.L_pool_38:
    .word UnkRam_02020C88
.L_pool_39:
    .word 0xFFFFFC3F
.L_skip_18:
    ldr	r0, .L_pool_41
    .hword 0x4904   @ ldr	r1, [pc, #16]	@ (0x80052cc)
.L_pool_40:
    .word 0x401188C2
    movs	r3, #160
    lsl	r3, r3, #2
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_41:
    .word UnkRam_02020C88
    .hword 0xFC3F, 0xFFFF   @ ldc2	15, cr15, [pc], #-1020	@ 0x8004ed4
.L_skip_22:
    ldr	r1, .L_pool_42
    ldr	r0, .L_pool_43
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_24
    ldr	r0, .L_pool_44
    ldr	r1, .L_pool_45
    ldrh	r2, [r0, #6]
    and	r1, r2
    movs	r3, #128
    lsl	r3, r3, #2
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_42:
    .word LinkState
.L_pool_43:
    .word 0x0000042C
.L_pool_44:
    .word UnkRam_02020C88
.L_pool_45:
    .word 0xFFFFFC3F
.L_skip_24:
    ldr	r0, .L_pool_46
    ldr	r1, .L_pool_47
    ldrh	r2, [r0, #6]
    and	r1, r2
    movs	r3, #144
    lsl	r3, r3, #2
.L_skip_23:
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #6]
.L_skip_21:
    ldr	r2, .L_pool_48
    movs	r0, #138
    lsl	r0, r0, #2
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    ldr	r1, .L_pool_49
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r1, .L_pool_50
    add	r2, r2, r1
    ldr	r0, .L_pool_51
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r1, #4
.L_skip_14:
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_loop_2
.L_pool_46:
    .word UnkRam_02020C88
.L_pool_47:
    .word 0xFFFFFC3F
.L_pool_48:
    .word SysState
.L_pool_49:
    .word 0xFFFC03FF
.L_pool_50:
    .word 0x0000022A
.L_pool_51:
    .word 0xFFFFFC03
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
