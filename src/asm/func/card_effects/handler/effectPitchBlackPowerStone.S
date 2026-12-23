.file "effectPitchBlackPowerStone.S"
.thumb
EffectPitchBlackPowerStone:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    add	r2, r1, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_case_3
.L_skip:
    ldr	r0, =EffectContext
    ldr	r3, =EffectContext_handler_step
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    sub	r0, #99
    cmp	r0, #29
    bls	.L_skip_2
    b	.L_case_3
.L_skip_2:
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
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_4
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_5
    .word .L_case_6
.L_case_6:
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #32
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    ldrh	r3, [r7, #0]
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    movs	r0, #67
    movs	r2, #3
    bl	QueueActionParams
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x0000803B
.L_skip_4:
    ldrh	r7, [r7, #0]
    lsl	r1, r7, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #32
    bl	QueueActionParams
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #100
    b	.L_return
.L_case_5:
    ldr	r4, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r4, r3
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_case_3
.L_skip_5:
    add	r0, r7, #0
    add	r1, r2, #0
    bl	ConditionPitchBlackPowerStone
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_case_3
.L_skip_6:
    movs	r6, #0
    mov	r8, r4
.L_loop_2:
    movs	r5, #0
    movs	r0, #11
    add	r1, r6, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - Duelist
    add	r0, r8
    add	r4, r1, r0
.L_loop:
    ldrb	r1, [r4, #0]
    add	r0, r7, #0
    bl	CanTargetPitchBlackPowerStone
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    add	r4, #1
    add	r5, #1
    cmp	r5, #9
    ble	.L_loop
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_2
    b	.L_case_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #10
    b	.L_return
    .ltorg
.L_case_2:
    add	r0, r7, #0
    add	r1, r2, #0
    bl	ConditionPitchBlackPowerStone
    cmp	r0, #0
    beq	.L_case_3
    movs	r6, #0
    ldr	r3, =Duelist
    mov	r8, r3
.L_loop_4:
    movs	r5, #0
    movs	r0, #11
    add	r1, r6, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - Duelist
    add	r0, r8
    add	r4, r1, r0
.L_loop_3:
    ldrb	r1, [r4, #0]
    add	r0, r7, #0
    bl	CanTargetPitchBlackPowerStone
    cmp	r0, #0
    bne	.L_skip_9
    add	r4, #1
    add	r5, #1
    cmp	r5, #9
    ble	.L_loop_3
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_4
    b	.L_case_3
    .ltorg
.L_case:
    ldr	r0, =0x00FE00FE
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r7, #0
    add	r1, r4, #0
    bl	CanTargetPitchBlackPowerStone
    cmp	r0, #0
    beq	.L_skip_10
    movs	r5, #1
    add	r0, r5, #0
    ldrb	r3, [r7, #0]
    and	r0, r3
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r2, =0x00008001
.L_skip_11:
    add	r1, r4, #0
    add	r0, r2, #0
    movs	r2, #1
    bl	QueueActionParams
    add	r0, r5, #0
    ldrb	r1, [r7, #0]
    and	r0, r1
    movs	r2, #60
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r2, =0x0000803C
.L_skip_12:
    ldrh	r3, [r7, #0]
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	QueueActionParams
    add	r0, r4, #0
    bl	F_08019670
    ldrh	r7, [r7, #0]
    lsl	r0, r7, #23
    lsr	r0, r0, #24
    movs	r1, #1
    bl	RemoveSpellCounters
    b	.L_case_3
    .ltorg
.L_skip_8:
    ldr	r0, =str_put_spell_counter_on_the_card
    bl	AskYesOrNoQuestion
    movs	r0, #120
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =str_select_card_to_put_spell_counter_on
    bl	AskQuestion
.L_skip_10:
    movs	r0, #99
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
