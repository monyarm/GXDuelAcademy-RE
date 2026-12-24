.file "stateMachineDuelScreen.S"
.thumb
StateMachineDuelScreen:
    push	{r4, r5, r6, lr}
    ldr	r1, =Duelist
    ldr	r2, =0x00005634
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #9
    lsr	r0, r0, #24
    add	r5, r1, #0
    cmp	r0, #14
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
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
    .word .L_case_15
.L_case:
    ldr	r0, =0x00008017
    bl	QueueAction
    b	.L_skip_3
    .ltorg
.L_case_2:
    ldr	r1, =AiState
    movs	r0, #0
    strb	r0, [r1, #1]
    ldr	r4, =0x00005636
    add	r1, r5, r4
    ldr	r0, =0xFFFF807F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    sub	r4, #2
    add	r3, r5, r4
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
.L_case_3:
    bl	RunAiBattlePhase
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    ldr	r2, =Duelist
    ldr	r0, =0x00005634
    add	r2, r2, r0
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    movs	r0, #1
    bl	FindEmptySpellTrapZone
    movs	r1, #63
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0x00009408
    orr	r1, r0
    movs	r0, #130
    bl	ActionMoveCard
    ldr	r2, =Duelist
    ldr	r1, =0x00005634
    add	r2, r2, r1
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =0x80200082
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    movs	r0, #131
    bl	GetCardName
    add	r2, r0, #0
    movs	r0, #1
    movs	r1, #2
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    ldr	r2, =Duelist
    ldr	r4, =0x00005634
    add	r2, r2, r4
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    ldr	r2, =0x00FFFFFF
    movs	r0, #1
    movs	r1, #131
    movs	r3, #1
    bl	RecordNormalSummon
    ldr	r2, =Duelist
    ldr	r0, =0x00005634
    add	r2, r2, r0
    b	.L_skip_6
    .ltorg
.L_case_8:
    ldr	r0, =0x0000801A
    bl	QueueAction
    ldr	r0, =0x0000800D
    bl	QueueAction
    ldr	r0, =0x0000800E
    bl	QueueAction
    ldr	r2, =Duelist
    ldr	r1, =0x00005634
    add	r2, r2, r1
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_9:
    movs	r0, #2
    movs	r1, #14
    movs	r2, #0
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_skip_3:
    ldr	r2, =Duelist
    ldr	r3, =0x00005634
    add	r2, r2, r3
.L_skip_6:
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
.L_skip_5:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_case_10:
    .hword 0x4C08
    add	r1, r5, r4
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0x0000562C
    add	r1, r5, r3
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    movs	r0, #12
    bl	QueueAction
    add	r4, #6
    add	r3, r5, r4
    b	.L_skip_7
    ldrsb	r6, [r5, r0]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_11:
    movs	r0, #21
    bl	QueueAction
    movs	r0, #0
    movs	r1, #1
    bl	DrawCards
    ldr	r0, =0x00008016
    bl	QueueAction
    ldr	r0, =0x00008017
    bl	QueueAction
    ldr	r4, =Duelist
    ldr	r0, =Duelist_skip_turn
    add	r6, r4, r0
    movs	r3, #65
    neg	r3, r3
    ldrb	r1, [r6, #0]
    and	r3, r1
    movs	r0, #127
    and	r3, r0
    ldr	r2, =Duelist_normal_summon_used
    add	r5, r4, r2
    sub	r0, #132
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #9
    neg	r2, r2
    and	r0, r2
    movs	r1, #17
    neg	r1, r1
    and	r0, r1
    strb	r0, [r5, #0]
    ldr	r1, =Duelist_unk_2AEF_3
    add	r0, r4, r1
    ldrb	r1, [r0, #0]
    and	r2, r1
    strb	r2, [r0, #0]
    ldr	r2, =Duelist_cannot_draw
    add	r5, r4, r2
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #29
    movs	r1, #1
    orr	r1, r0
    lsl	r1, r1, #4
    movs	r0, #113
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    movs	r0, #128
    orr	r3, r0
    strb	r3, [r6, #0]
    ldr	r3, =0x00005634
    add	r4, r4, r3
    ldr	r2, [r4, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_12:
    .hword 0x4804
    add	r4, r5, r0
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    bl	RunCardCommand
    b	.L_skip_5
    ldrsb	r1, [r5, r1]
    .hword 0x0000
.L_skip_8:
    movs	r0, #3
    movs	r1, #0
    bl	RunFieldCommands
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_9
    cmp	r0, #2
    beq	.L_skip_10
    b	.L_skip_5
.L_skip_10:
    ldr	r0, =DuelState
    ldrh	r0, [r0, #24]
    lsl	r0, r0, #23
    lsr	r0, r0, #28
    cmp	r0, #2
    bne	.L_skip_11
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r0, #1
    ldrb	r2, [r4, #0]
    orr	r0, r2
    strb	r0, [r4, #0]
    ldr	r3, =0x00005668
    add	r2, r5, r3
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r4, =0x0000566A
    add	r1, r5, r4
    movs	r0, #31
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =0xFFFFFE1F
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    b	.L_skip_5
    .ltorg
.L_skip_9:
    ldr	r4, =0x00002C28
    add	r0, r5, r4
    ldr	r1, [r0, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    movs	r1, #132
    lsl	r1, r1, #2
    add	r0, r5, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    movs	r1, #127
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_13
    cmp	r1, #15
    bne	.L_skip_14
    movs	r0, #0
    bl	FindEmptySpellTrapZone
    movs	r1, #63
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0x00001408
    orr	r1, r0
    movs	r0, #6
    bl	ActionMoveCard
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    movs	r0, #58
    movs	r1, #6
    bl	QueueActionParam
.L_skip_14:
    ldr	r0, =0x00200006
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r2, =0x00005630
    add	r1, r5, r2
    ldr	r0, [r1, #0]
    ldr	r2, =0xFF807FFF
    and	r0, r2
    str	r0, [r1, #0]
    ldr	r4, =0x00005632
    add	r3, r5, r4
    ldr	r1, =0xFFFF807F
    add	r0, r1, #0
    ldrh	r4, [r3, #0]
    and	r0, r4
    strh	r0, [r3, #0]
    ldr	r3, =0x00005636
    add	r0, r5, r3
    ldrh	r4, [r0, #0]
    and	r1, r4
    strh	r1, [r0, #0]
    ldr	r0, =0x00005634
    add	r4, r5, r0
    ldr	r3, [r4, #0]
    lsl	r0, r3, #9
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #15
    and	r2, r3
    orr	r2, r0
    str	r2, [r4, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_13:
    movs	r0, #0
    bl	BeginBattlePhaseStep
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_15
    b	.L_skip_5
.L_skip_15:
    ldr	r3, =Duelist
    ldr	r1, =0x00005632
    add	r2, r3, r1
    ldr	r1, =0xFFFF807F
    add	r0, r1, #0
    ldrh	r4, [r2, #0]
    and	r0, r4
    strh	r0, [r2, #0]
    ldr	r2, =0x00005636
    add	r0, r3, r2
    ldrh	r4, [r0, #0]
    and	r1, r4
    strh	r1, [r0, #0]
    ldr	r0, =0x00005634
    add	r3, r3, r0
.L_skip_7:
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
    b	.L_skip_5
    .ltorg
.L_case_14:
    .hword 0x2000
    bl	StateMachineDuelPhases
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_16
    b	.L_skip_5
.L_skip_16:
    ldr	r4, =BattleState
    movs	r0, #1
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r0, #97
    movs	r2, #1
    bl	QueueActionParams
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r0, #59
    movs	r2, #13
    bl	QueueActionParams
    movs	r2, #0
    add	r6, r4, #0
    add	r6, #92
    ldr	r3, =TargetSelect + TargetSelect_field + 0xB
    ldr	r0, =0xFFFFA9E5
    add	r5, r3, r0
.L_loop:
    add	r0, r2, r6
    add	r1, r2, r3
    ldrb	r1, [r1, #0]
    strb	r1, [r0, #0]
    add	r2, #1
    cmp	r2, #4
    ble	.L_loop
    ldr	r2, =0x00005636
    add	r1, r5, r2
    ldr	r0, =0xFFFF807F
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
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
    movs	r0, #0
    strb	r0, [r4, #10]
    strb	r0, [r4, #11]
    strb	r0, [r4, #12]
    strb	r0, [r4, #13]
    b	.L_skip_5
    .ltorg
.L_case_15:
    .hword 0x4906
    add	r0, r5, r1
    movs	r1, #2
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    movs	r0, #0
    bl	RunBattleSteps
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000
    ldrsb	r6, [r5, r0]
    .hword 0x0000
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
