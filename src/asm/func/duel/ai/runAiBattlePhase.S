.file "runAiBattlePhase.S"
.thumb
RunAiBattlePhase:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r4, =AiState
    ldrb	r0, [r4, #1]
    cmp	r0, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r0, #2
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_5
.L_skip_4:
    movs	r7, #0
    ldr	r0, =Duelist
    mov	r8, r0
.L_loop:
    ldr	r0, =TargetSelect - Duelist + TargetSelect_field + 0xB
    add	r0, r8
    add	r0, r7, r0
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_8
    add	r0, r5, #0
    bl	CanChangePosition
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #127
    and	r0, r5
    lsl	r4, r0, #2
    add	r4, r4, r0
    lsl	r4, r4, #4
    lsr	r1, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r1
    add	r4, r4, r0
    mov	r0, r8
    add	r0, #40
    add	r0, r4, r0
    ldr	r6, [r0, #0]
    bl	F_08076660
    add	r4, r8
    add	r0, r4, #0
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_9
    ldr	r0, =AiWork
    ldrh	r0, [r0, #2]
    cmp	r0, r6
    bge	.L_skip_8
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    movs	r2, #1
    ldr	r1, =card_number_to_id
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r4, [r0, #0]
.ifdef REGION_JP
    movs	r0, #144
    lsl	r0, r0, #5
.else
    ldr	r0, =CARD_BLAST_SPHERE
    cmp	r4, r0
    beq	.L_skip_12
    cmp	r4, r0
    bgt	.L_skip_13
    sub	r0, #174
.endif
    cmp	r4, r0
    beq	.L_skip_12
    cmp	r4, r0
.ifdef REGION_JP
    bgt	.L_jp
.else
    bgt	.L_skip_14
.endif
    sub	r0, #61
    cmp	r4, r0
    beq	.L_skip_12
.ifdef REGION_JP
    cmp	r4, r0
    bgt	.L_skip_14
    sub	r0, #40
    b	.L_jp_2
.else
    add	r0, #40
    b	.L_skip_15
.endif
    .ltorg
.L_skip_14:
.ifdef REGION_JP
    ldr	r0, =0x000011D8
.else
    ldr	r0, =CARD_MORPHING_JAR
.endif
    cmp	r4, r0
    beq	.L_skip_12
.ifdef REGION_JP
    add	r0, #29
    b	.L_jp_2
    .ltorg
.L_jp:
    ldr	r0, =CARD_MORPHING_JAR_2
    cmp	r4, r0
    beq	.L_skip_12
    cmp	r4, r0
    bgt	.L_skip_13
    sub	r0, #227
    cmp	r4, r0
    beq	.L_skip_12
    add	r0, #171
.L_jp_2:
    cmp	r4, r0
    beq	.L_skip_12
    b	.L_skip_17
.else
    add	r0, #11
    b	.L_skip_15
.endif
    .ltorg
.L_skip_13:
    ldr	r0, =CARD_KISEITAI
    cmp	r4, r0
    beq	.L_skip_12
.ifdef REGION_JP
    add	r0, #163
.else
    cmp	r4, r0
    bgt	.L_skip_16
    sub	r0, #63
    cmp	r4, r0
    beq	.L_skip_12
    add	r0, #56
.L_skip_15:
    cmp	r4, r0
    beq	.L_skip_12
    b	.L_skip_17
    .ltorg
.L_skip_16:
    ldr	r0, =CARD_4_STARRED_LADYBUG_OF_DOOM
    cmp	r4, r0
    beq	.L_skip_12
    ldr	r0, =CARD_GIANT_KOZAKY
.endif
    cmp	r4, r0
    bne	.L_skip_17
.L_skip_12:
    movs	r2, #0
.L_skip_17:
    cmp	r2, #0
    beq	.L_skip_8
    movs	r0, #1
    add	r1, r5, #0
    bl	RecordFlipSummon
    b	.L_skip_18
    .ltorg
.L_skip_9:
    ldr	r0, =AiWork
    ldrh	r0, [r0, #2]
    cmp	r0, r6
    bgt	.L_skip_11
.L_skip_8:
    add	r7, #1
    cmp	r7, #4
.ifdef REGION_JP
    ble	.L_loop
.else
    bgt	.L_skip_19
    b	.L_loop
.endif
.L_skip_19:
    b	.L_skip_20
    .ltorg
.L_skip_2:
    movs	r7, #0
    ldr	r4, =Duelist
    ldr	r6, =card_number_to_id
.L_loop_2:
    ldr	r1, =TargetSelect - Duelist + TargetSelect_field + 0xB
    add	r0, r4, r1
    add	r0, r7, r0
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_21
    movs	r0, #1
    add	r1, r5, #0
    bl	F_08079200
    cmp	r0, #0
    beq	.L_skip_21
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r6
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BARREL_DRAGON
    cmp	r1, r0
    beq	.L_skip_22
    ldr	r0, =CARD_BLOWBACK_DRAGON
    cmp	r1, r0
    bne	.L_skip_21
.L_skip_22:
    movs	r0, #1
    add	r1, r5, #0
    bl	CanActivateOutsideChain
    cmp	r0, #0
    bne	.L_skip_23
.L_skip_21:
    add	r7, #1
    cmp	r7, #4
    ble	.L_loop_2
.L_skip_20:
    ldr	r1, =AiState
    ldrb	r0, [r1, #1]
    add	r0, #1
    strb	r0, [r1, #1]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_7:
    ldr	r2, =Duelist
    ldr	r0, =0x00005630
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r1, =0x00005632
    add	r2, r2, r1
    ldr	r0, =0xFFFF807F
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    bl	F_08061E2C
    cmp	r0, #0
    bne	.L_skip_24
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_24:
    movs	r0, #0
    movs	r1, #3
    movs	r2, #0
    bl	TriggerCardEffectEvent
    ldrb	r0, [r4, #1]
    add	r0, #1
    strb	r0, [r4, #1]
    movs	r0, #0
    b	.L_return
.L_skip_11:
    movs	r0, #1
    add	r1, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ChangeBattlePosition
.L_skip_18:
    add	r1, r5, #0
    movs	r0, #59
    movs	r2, #8
    bl	QueueActionParams
    movs	r0, #0
    b	.L_return
.L_skip_23:
    ldr	r0, =0x00008001
    add	r1, r5, #0
    movs	r2, #1
    bl	QueueActionParams
    movs	r0, #6
    bl	F_080086EC
    ldr	r0, =SysState
    movs	r1, #130
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    add	r0, r5, #0
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #6
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    ldr	r0, =0x80600000
    orr	r0, r5
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_5:
    movs	r0, #1
    bl	RunBattlePhaseSteps
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
