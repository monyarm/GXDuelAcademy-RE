.file "effectPowerBond.S"
.thumb
EffectPowerBond:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    bl	EffectFusionSummon
    cmp	r0, #98
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r3, =Duelist
    ldrh	r2, [r3, #22]
    lsl	r1, r2, #20
    lsr	r0, r1, #25
    cmp	r0, #126
    bhi	.L_skip_3
    add	r0, #1
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #5
    ldr	r1, =~Duelist_fusion_summons_MASK
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #22]
.L_skip_3:
    ldr	r2, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_4
    ldr	r1, =SysState_duel
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #4
    bne	.L_skip_4
    ldr	r2, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r1, r3, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #1
    ldrb	r3, [r7, #0]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r0, =str_special_summon_a_monster_via_fusion_good
    bl	ExamDialogueShow
.L_skip_4:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r2, [r7, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    ldr	r3, =EffectContext
    mov	r8, r3
    ldr	r2, =EffectContext_monster_to_summon
    add	r8, r2
    mov	r3, r8
    ldrb	r2, [r3, #0]
    movs	r3, #15
    bl	QueueLinkCardOrZone
    ldr	r5, =Duelist
    ldrb	r0, [r7, #0]
    lsl	r1, r0, #31
    lsr	r0, r1, #31
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r0, r0, r5
    ldr	r2, =Duelist_countdown_active
    add	r0, r0, r2
    ldr	r3, [r0, #0]
    lsl	r3, r3, #15
    lsr	r0, r1, #31
    add	r4, r0, #0
    mul	r4, r6
    add	r4, r4, r5
    add	r1, r0, #0
    add	r0, r1, #0
    mul	r0, r6
    add	r0, r0, r5
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #28
    add	r4, r4, r2
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #13
    ldr	r1, [r4, #0]
    ldr	r2, =0xFFFE1FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r4, #0]
    lsr	r3, r3, #28
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r3, r3, r0
    ldr	r1, =Duelist_power_bond_monsters
    add	r5, r5, r1
    add	r3, r3, r5
    mov	r2, r8
    ldrb	r0, [r2, #0]
    strb	r0, [r3, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
