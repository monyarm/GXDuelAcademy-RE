.file "runDuelScreenState.S"
.thumb
RunDuelScreenState:
    push	{lr}
    ldr	r1, =DuelState
    ldrb	r2, [r1, #1]
    movs	r0, #16
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, [r1, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    sub	r0, #1
    cmp	r0, #37
    bls	.L_skip_3
    b	.L_skip_4
.L_skip_3:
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
    .word .L_case_10
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
    .word .L_case_15
    .word .L_case_16
    .word .L_case_17
    .word .L_case_18
    .word .L_case_19
    .word .L_case_20
    .word .L_case_21
    .word .L_case_22
    .word .L_case_23
    .word .L_case_24
    .word .L_case_25
    .word .L_case_25
    .word .L_case_25
.L_case:
    bl	RunSelectScreen
    b	.L_skip_5
.L_case_2:
    bl	F_0800AA3C
    b	.L_skip_5
.L_case_3:
    bl	RunHighlightScreen
    b	.L_skip_5
.L_case_4:
    bl	RunCardMoveScreen
    b	.L_skip_5
.L_case_7:
    bl	F_0800A86C
    b	.L_skip_5
.L_case_8:
    bl	RunBlockZoneScreen
    b	.L_skip_5
.L_case_6:
    bl	F_0800A9F4
    b	.L_skip_5
.L_case_5:
    bl	F_0800AA1C
    b	.L_skip_5
.L_case_9:
    bl	RunPhaseScreen
    b	.L_skip_5
.L_case_10:
    bl	RunBattlePhaseScreen
    b	.L_skip_5
.L_case_11:
    bl	RunDuelTextScreen
    b	.L_skip_5
.L_case_12:
    bl	F_0800B17C
    b	.L_skip_5
.L_case_13:
    bl	RunShowCardScreen
    b	.L_skip_5
.L_case_14:
    bl	RunMessageScreen
    b	.L_skip_5
.L_case_15:
    bl	F_0800B0DC
    b	.L_skip_5
.L_case_17:
    bl	F_0800AF48
    b	.L_skip_5
.L_case_16:
    bl	F_0800B118
    b	.L_skip_5
.L_case_18:
    bl	F_0800B374
    b	.L_skip_5
.L_case_19:
    bl	F_0800AF94
    b	.L_skip_5
.L_case_20:
    bl	RunLifePointsScreen
    b	.L_skip_5
.L_case_21:
    bl	F_0800AD18
    b	.L_skip_5
.L_case_22:
    bl	RunCoinCallScreen
    b	.L_skip_5
.L_case_23:
    bl	RunCoinsScreen
    b	.L_skip_5
.L_case_24:
    bl	RunDieScreen
    b	.L_skip_5
.L_case_25:
    bl	F_0800B398
    b	.L_skip_5
.L_skip_4:
    movs	r0, #17
    neg	r0, r0
    and	r0, r2
    strb	r0, [r1, #1]
    b	.L_skip_2
.L_skip_5:
    movs	r0, #1
    b	.L_return
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
