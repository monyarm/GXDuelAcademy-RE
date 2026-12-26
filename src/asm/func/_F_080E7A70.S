.file "_F_080E7A70.S"
.thumb
F_080E7A70:
    push	{r4, r5, r6, r7, lr}
    ldr	r1, =SysState
    movs	r2, #250
    lsl	r2, r2, #1
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #18
    lsr	r0, r0, #24
    sub	r0, #1
    add	r4, r1, #0
    cmp	r0, #5
    bls	.L_skip
    b	.L_skip_2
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
    ldr	r5, =VRAM + 0x4400
    movs	r1, #160
    lsl	r1, r1, #7
    add	r0, r5, #0
    bl	FastClearMemory
    movs	r0, #32
    movs	r1, #20
    bl	InitTextCanvas
    ldr	r2, =TextState
    movs	r0, #2
    neg	r0, r0
    ldrb	r4, [r2, #8]
    and	r0, r4
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r1, =font_desc_glyphs
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r4, =str_debug_menu_title
    movs	r0, #33
    movs	r1, #9
    movs	r2, #1
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #32
    movs	r1, #8
    movs	r2, #5
    add	r3, r4, #0
    bl	DrawText
    ldr	r3, =str_debug_story_duel
    movs	r0, #16
    movs	r1, #32
    movs	r2, #7
    bl	DrawText
    add	r0, r5, #0
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r0, =DebugMenu
    ldrh	r0, [r0, #4]
    bl	DrawDebugStoryDuel
    ldr	r2, =SysState
    movs	r0, #250
    lsl	r0, r0, #1
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r3
    b	.L_skip_3
    .ltorg
.L_case_2:
    .hword 0x21A4
    lsl	r1, r1, #1
    add	r0, r4, r1
    ldrh	r1, [r0, #0]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #2
    bl	PlaySfx
    ldr	r2, =0x000001F3
    add	r1, r4, r2
    movs	r0, #63
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #250
    lsl	r0, r0, #1
    add	r2, r4, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =0xFFFFC03F
    ldrh	r4, [r2, #0]
    and	r0, r4
    strh	r0, [r2, #0]
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFC03FFF
    and	r0, r1
    str	r0, [r2, #0]
.L_loop:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =DebugMenu
    ldrh	r0, [r1, #4]
    cmp	r0, #69
    bhi	.L_skip_5
    add	r0, #1
    strh	r0, [r1, #4]
    ldrh	r0, [r1, #4]
    bl	DrawDebugStoryDuel
.L_skip_5:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, =DebugMenu
    ldrh	r0, [r1, #4]
    cmp	r0, #0
    beq	.L_skip_6
    sub	r0, #1
    strh	r0, [r1, #4]
    ldrh	r0, [r1, #4]
    bl	DrawDebugStoryDuel
.L_skip_6:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =DebugMenu
    ldrh	r1, [r0, #4]
    add	r6, r0, #0
    cmp	r1, #60
    bhi	.L_skip_8
    add	r0, r1, #0
    add	r0, #10
    b	.L_skip_9
    .ltorg
.L_skip_8:
    movs	r0, #70
.L_skip_9:
    strh	r0, [r6, #4]
    ldrh	r0, [r6, #4]
    bl	DrawDebugStoryDuel
.L_skip_7:
    ldr	r1, =SysState
    movs	r4, #164
    lsl	r4, r4, #1
    add	r1, r1, r4
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r0, =DebugMenu
    ldrh	r1, [r0, #4]
    add	r6, r0, #0
    cmp	r1, #10
    bls	.L_skip_11
    add	r0, r1, #0
    sub	r0, #10
    b	.L_skip_12
    .ltorg
.L_skip_11:
    movs	r0, #0
.L_skip_12:
    strh	r0, [r6, #4]
    ldrh	r0, [r6, #4]
    bl	DrawDebugStoryDuel
.L_skip_10:
    ldr	r4, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loop
    movs	r0, #1
    bl	PlaySfx
    movs	r1, #250
    lsl	r1, r1, #1
    add	r3, r4, r1
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	FadeOut
    cmp	r0, #0
    beq	.L_loop
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r2, =SysState
    movs	r4, #250
    lsl	r4, r4, #1
    add	r2, r2, r4
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r3
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    .hword 0x490E
    ldr	r4, =DebugMenu
    ldrh	r2, [r4, #4]
    lsl	r0, r2, #7
    add	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #2
    bl	StartDuel
    ldrh	r0, [r4, #4]
    bl	GetDebugStoryDuelist
    ldr	r3, =SysState
    movs	r4, #130
    lsl	r4, r4, #2
    add	r2, r3, r4
    movs	r1, #63
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r1, =0xFFFFFC0F
    ldrh	r4, [r2, #0]
    and	r1, r4
    orr	r1, r0
    strh	r1, [r2, #0]
    movs	r0, #250
    lsl	r0, r0, #1
    add	r3, r3, r0
    b	.L_skip_13
    .word debug_story_duels
    .ltorg
.L_case_5:
    movs	r1, #129
    lsl	r1, r1, #2
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_skip_15
.L_skip_14:
    bl	_call_via_r0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_16
    b	.L_loop
.L_skip_16:
    movs	r2, #250
    lsl	r2, r2, #1
    add	r3, r4, r2
    b	.L_skip_13
.L_case_6:
    ldr	r2, =0x000001F3
    add	r1, r4, r2
    movs	r0, #63
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #250
    lsl	r0, r0, #1
    add	r2, r4, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =0xFFFFC03F
    ldrh	r4, [r2, #0]
    and	r0, r4
    movs	r1, #64
.L_skip_3:
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_loop
    .ltorg
.L_skip_2:
    ldr	r4, .L_pool_1
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #29
    lsr	r0, r0, #9
    movs	r2, #144
    lsl	r2, r2, #13
    add	r0, r0, r2
    movs	r1, #8
    orr	r0, r1
    movs	r1, #0
    movs	r2, #1
    bl	AddOamEntry
    movs	r6, #2
    ldr	r7, =0x000040C0
    add	r4, #6
.L_loop_2:
    lsl	r0, r6, #1
    add	r0, r0, r4
    ldrh	r5, [r0, #0]
    cmp	r6, #3
    beq	.L_skip_17
    cmp	r6, #3
    bgt	.L_skip_18
    cmp	r6, #2
    beq	.L_skip_19
    b	.L_skip_20
.L_pool_1:
    .word DebugMenu
    .ltorg
.L_skip_18:
    cmp	r6, #5
    beq	.L_skip_21
    b	.L_skip_20
.L_skip_19:
    movs	r0, #120
    movs	r1, #50
    ldr	r2, =table_17D7A44
    bl	F_080E7998
    ldr	r0, =0x00300088
    add	r1, r7, #0
    movs	r2, #192
    lsl	r2, r2, #1
    bl	AddOamEntry
    ldr	r0, =0x003000C8
    add	r1, r7, #0
    movs	r2, #196
    lsl	r2, r2, #1
    bl	AddOamEntry
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    add	r2, r5, #1
    movs	r0, #136
    movs	r1, #66
    bl	DrawObjDigits
    add	r0, r5, #0
    bl	FindTimedDuel
    add	r2, r0, #0
    movs	r0, #168
    movs	r1, #66
    bl	DrawObjDigits
    add	r0, r5, #0
    bl	GetTimedDuelDraftNumber
    add	r2, r0, #0
    movs	r0, #200
    movs	r1, #66
    bl	DrawObjDigits
    b	.L_skip_22
.L_skip_21:
    add	r2, r5, #1
    movs	r0, #120
    movs	r1, #98
    bl	DrawObjDigits
    ldr	r0, =0x00600088
    add	r1, r7, #0
    movs	r2, #200
    lsl	r2, r2, #1
    bl	AddOamEntry
    ldr	r0, =0x006000C8
    add	r1, r7, #0
    movs	r2, #204
    lsl	r2, r2, #1
    bl	AddOamEntry
    b	.L_skip_22
    .ltorg
.L_skip_20:
    lsl	r1, r6, #4
    add	r1, #18
    movs	r0, #120
    add	r2, r5, #0
    bl	DrawObjDigits
.L_skip_22:
    add	r6, #1
    cmp	r6, #5
    ble	.L_loop_2
    ldr	r2, =SysState
    movs	r4, #164
    lsl	r4, r4, #1
    add	r1, r2, r4
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    add	r4, r2, #0
    ldr	r6, =DebugMenu
    cmp	r0, #0
    beq	.L_skip_23
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #29
    lsr	r0, r1, #29
    cmp	r0, #1
    bls	.L_skip_23
    sub	r0, #1
    movs	r1, #7
    and	r0, r1
    movs	r1, #8
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r6, #0]
.L_skip_23:
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_24
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #29
    lsr	r0, r1, #29
    cmp	r0, #5
    bhi	.L_skip_24
    add	r0, #1
    movs	r1, #7
    and	r0, r1
    movs	r1, #8
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r6, #0]
.L_skip_24:
    add	r3, r6, #0
    ldrb	r0, [r3, #0]
    movs	r2, #7
    and	r2, r0
    cmp	r2, #0
    bne	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    cmp	r2, #6
    bne	.L_skip_27
    b	.L_skip_26
.L_skip_27:
    movs	r7, #0
    lsl	r2, r0, #29
    lsr	r0, r2, #29
    cmp	r0, #3
    beq	.L_skip_28
    cmp	r0, #3
    bgt	.L_skip_29
    cmp	r0, #2
    bne	.L_skip_30
    b	.L_skip_31
.L_skip_30:
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    cmp	r0, #4
    beq	.L_skip_32
    cmp	r0, #5
    bne	.L_skip_33
    b	.L_skip_34
.L_skip_33:
    b	.L_skip_26
.L_skip_32:
    movs	r5, #48
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_35
    lsr	r0, r2, #28
    add	r3, #6
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #47
    bgt	.L_skip_35
    lsr	r0, r2, #28
    add	r0, r0, r3
    lsr	r1, r2, #28
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    add	r1, #1
    strh	r1, [r0, #0]
.L_skip_35:
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r4, r2
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_36
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #29
    lsr	r0, r1, #28
    add	r2, r6, #6
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    add	r0, #10
    cmp	r0, r5
    bge	.L_skip_37
    lsr	r0, r1, #28
    add	r0, r0, r2
    lsr	r1, r1, #28
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    add	r1, #10
    strh	r1, [r0, #0]
    b	.L_skip_36
.L_skip_37:
    lsr	r0, r1, #28
    add	r0, r0, r2
    strh	r5, [r0, #0]
.L_skip_36:
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r4, r2
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_38
    ldrb	r4, [r6, #0]
    lsl	r1, r4, #29
    lsr	r0, r1, #28
    add	r2, r6, #6
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, r7
    ble	.L_skip_38
    lsr	r0, r1, #28
    add	r0, r0, r2
    lsr	r1, r1, #28
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    sub	r1, #1
    strh	r1, [r0, #0]
.L_skip_38:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    add	r0, #184
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_39
    b	.L_skip_26
.L_skip_39:
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #29
    lsr	r0, r1, #28
    add	r2, r6, #6
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #10
    bgt	.L_skip_40
    b	.L_skip_41
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    movs	r5, #99
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_42
    lsr	r0, r2, #28
    add	r3, #6
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #98
    bgt	.L_skip_42
    lsr	r0, r2, #28
    add	r0, r0, r3
    lsr	r1, r2, #28
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    add	r1, #1
    strh	r1, [r0, #0]
.L_skip_42:
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r4, r2
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_43
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #29
    lsr	r0, r1, #28
    add	r2, r6, #6
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    add	r0, #10
    cmp	r0, r5
    bge	.L_skip_44
    lsr	r0, r1, #28
    add	r0, r0, r2
    lsr	r1, r1, #28
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    add	r1, #10
    strh	r1, [r0, #0]
    b	.L_skip_43
.L_skip_44:
    lsr	r0, r1, #28
    add	r0, r0, r2
    strh	r5, [r0, #0]
.L_skip_43:
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r4, r2
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_45
    ldrb	r4, [r6, #0]
    lsl	r1, r4, #29
    lsr	r0, r1, #28
    add	r2, r6, #6
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, r7
    ble	.L_skip_45
    lsr	r0, r1, #28
    add	r0, r0, r2
    lsr	r1, r1, #28
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    sub	r1, #1
    strh	r1, [r0, #0]
.L_skip_45:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    add	r0, #184
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_26
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #29
    lsr	r0, r1, #28
    add	r2, r6, #6
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #10
    ble	.L_skip_41
.L_skip_40:
    lsr	r0, r1, #28
    add	r0, r0, r2
    lsr	r1, r1, #28
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    sub	r1, #10
    strh	r1, [r0, #0]
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_41:
    lsr	r0, r1, #28
    add	r0, r0, r2
    strh	r7, [r0, #0]
    b	.L_skip_26
.L_skip_31:
    ldr	r1, =SysState
    movs	r4, #164
    lsl	r4, r4, #1
    add	r1, r1, r4
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_46
    ldrh	r0, [r3, #2]
    cmp	r0, #1
    bls	.L_skip_46
    sub	r0, #1
    strh	r0, [r3, #2]
    ldrh	r0, [r3, #2]
    bl	DrawDebugDuelistName
.L_skip_46:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_26
    ldr	r1, =DebugMenu
    ldrh	r0, [r1, #2]
    cmp	r0, #34
    bhi	.L_skip_26
    add	r0, #1
    strh	r0, [r1, #2]
    ldrh	r0, [r1, #2]
    bl	DrawDebugDuelistName
    b	.L_skip_26
    .ltorg
.L_skip_34:
    ldr	r1, =SysState
    movs	r4, #164
    lsl	r4, r4, #1
    add	r1, r1, r4
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_47
    lsr	r0, r2, #28
    add	r3, r6, #6
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #5
    bgt	.L_skip_47
    lsr	r1, r2, #28
    add	r1, r1, r3
    lsr	r0, r2, #28
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #29
    lsr	r0, r0, #28
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    bl	DrawDebugCategory
.L_skip_47:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_26
    ldr	r4, =DebugMenu
    ldrb	r1, [r4, #0]
    lsl	r2, r1, #29
    lsr	r0, r2, #28
    add	r3, r4, #6
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, r7
    ble	.L_skip_26
    lsr	r1, r2, #28
    add	r1, r1, r3
    lsr	r0, r2, #28
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    sub	r0, #1
    strh	r0, [r1, #0]
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #29
    lsr	r0, r0, #28
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    bl	DrawDebugCategory
.L_skip_26:
    ldr	r4, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r0, r4, r2
    ldrh	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_48
    ldr	r1, =DebugMenu
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #6
    bne	.L_skip_49
    movs	r0, #1
    bl	PlaySfx
.L_skip_15:
    movs	r0, #250
    lsl	r0, r0, #1
    add	r3, r4, r0
.L_skip_13:
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    b	.L_loop
    .ltorg
.L_skip_48:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_50
    b	.L_loop
.L_skip_50:
    ldr	r1, =0x000001F3
    add	r6, r4, r1
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r4, r2
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r2
    strb	r0, [r6, #0]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip_49:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
