.file "startBattle.S"
.thumb
StartBattle:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	r9, r0
    ldr	r4, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r5, r4, r0
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #17
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    movs	r0, #1
    b	.L_skip_4
    .ltorg
.L_skip:
    movs	r6, #0
    ldr	r3, =BattleState + BattleState_monsters
    movs	r0, #1
    mov	r2, r9
    sub	r0, r0, r2
    movs	r1, #11
    mul	r1, r0
    ldr	r2, =TargetSelect - Duelist
    add	r0, r4, r2
    add	r2, r1, r0
.L_loop:
    add	r1, r6, r3
    ldrb	r0, [r2, #0]
    strb	r0, [r1, #0]
    add	r2, #1
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    movs	r3, #0
    str	r3, [sp, #0]
    movs	r6, #0
.L_loop_3:
    movs	r0, #5
    mov	r8, r0
    add	r1, r6, #1
    mov	sl, r1
.L_loop_2:
    movs	r0, #11
    mul	r0, r6
    add	r0, r8
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist
    add	r1, r2, r3
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_5
    movs	r7, #127
    add	r0, r4, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    lsr	r2, r4, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r2, r1, r0
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =CARD_FAIRY_BOX
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_5
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_5
    ldr	r0, [r2, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    and	r3, r0
    lsr	r5, r3, #7
    movs	r0, #1
    mov	r2, r9
    sub	r0, r0, r2
    cmp	r5, r0
    bne	.L_skip_5
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_5
    add	r0, r4, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
    movs	r3, #1
    str	r3, [sp, #0]
    lsl	r0, r5, #31
    movs	r1, #131
    lsl	r1, r1, #22
    orr	r4, r1
    orr	r0, r4
    ldr	r2, =BattleState
    ldr	r1, [r2, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    ldrh	r2, [r2, #2]
    lsl	r2, r2, #19
    lsr	r2, r2, #24
    lsl	r2, r2, #16
    orr	r1, r2
    bl	TriggerCardEffectEventAtLocation
.L_skip_5:
    movs	r0, #1
    add	r8, r0
    mov	r1, r8
    cmp	r1, #9
    ble	.L_loop_2
    mov	r6, sl
    cmp	r6, #1
    ble	.L_loop_3
    ldr	r2, [sp, #0]
    cmp	r2, #0
    bne	.L_skip_6
    mov	r3, r9
    sub	r0, r0, r3
    ldr	r1, =BattleState
    ldr	r2, [r1, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    ldrh	r1, [r1, #2]
    lsl	r1, r1, #19
    lsr	r1, r1, #24
    lsl	r1, r1, #16
    orr	r2, r1
    movs	r1, #16
    bl	TriggerCardEffectEvent
.L_skip_6:
    ldr	r2, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =~TargetSelect_phase_substep_MASK
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_7
    .ltorg
.L_skip_3:
    bl	IsBattleInvalid
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r1, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r2, r4, r1
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r2, [r5, #0]
    and	r0, r2
    movs	r3, #160
    lsl	r3, r3, #4
    add	r1, r3, #0
    b	.L_skip_9
    .ltorg
.L_skip_8:
    ldr	r1, =BattleState
    movs	r0, #16
    ldrb	r2, [r1, #1]
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_7
    strb	r0, [r1, #10]
    strb	r0, [r1, #11]
    strb	r0, [r1, #12]
    strb	r0, [r1, #13]
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =~TargetSelect_phase_substep_MASK
    and	r0, r2
.L_skip_9:
    orr	r0, r1
    strh	r0, [r5, #0]
.L_skip_7:
    movs	r0, #0
.L_skip_4:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
