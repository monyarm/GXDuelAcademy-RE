.file "prepareAiSummon.S"
.thumb
PrepareAiSummon:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #76
    add	r7, r1, #0
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r5, #24
    lsr	r1, r1, #24
    mov	r8, r1
    lsr	r0, r0, #24
    strb	r0, [r7, #0]
    mov	r1, r8
    strb	r1, [r7, #1]
    movs	r1, #255
    strb	r1, [r7, #2]
    movs	r1, #8
    neg	r1, r1
    ldrb	r2, [r7, #3]
    and	r1, r2
    movs	r2, #121
    neg	r2, r2
    and	r1, r2
    strb	r1, [r7, #3]
    sub	r0, #1
    cmp	r0, #8
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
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
    movs	r0, #1
    movs	r1, #0
    bl	FindFreeMonsterZone
    add	r1, r0, #0
    movs	r0, #1
    neg	r0, r0
    cmp	r1, r0
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    movs	r0, #7
    and	r1, r0
    movs	r0, #8
    neg	r0, r0
    ldrb	r3, [r7, #3]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r7, #3]
    movs	r0, #1
    b	.L_skip_4
.L_case_2:
    ldr	r0, =0x0000270F
    movs	r1, #1
    movs	r2, #0
    movs	r3, #255
    bl	FindWeakestTributeForAi
    add	r6, r0, #0
    cmp	r6, #255
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    movs	r4, #121
    neg	r4, r4
    ldrb	r0, [r7, #3]
    and	r4, r0
    movs	r0, #8
    orr	r4, r0
    strb	r4, [r7, #3]
    lsl	r0, r6, #24
    lsr	r0, r0, #24
    movs	r2, #208
    lsl	r2, r2, #4
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r7, #4]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r4, =0x0000270F
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #0
    movs	r3, #255
    bl	FindWeakestTributeForAi
    add	r6, r0, #0
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #0
    add	r3, r6, #0
    bl	FindWeakestTributeForAi
    add	r2, r0, #0
    cmp	r6, #255
    bne	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    cmp	r2, #255
    bne	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    movs	r4, #121
    neg	r4, r4
    ldrb	r3, [r7, #3]
    and	r4, r3
    movs	r0, #16
    orr	r4, r0
    strb	r4, [r7, #3]
    lsl	r0, r6, #24
    lsr	r0, r0, #24
    movs	r3, #208
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r7, #4]
    lsl	r0, r2, #24
    lsr	r0, r0, #24
    orr	r0, r1
    strh	r0, [r7, #6]
.L_skip_6:
    ldr	r5, =Duelist
    movs	r3, #127
    add	r0, r6, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #50]
    lsl	r0, r1, #20
    lsr	r0, r0, #24
    and	r3, r0
    movs	r0, #7
    and	r3, r0
    movs	r0, #8
    neg	r0, r0
    and	r4, r0
    orr	r4, r3
    strb	r4, [r7, #3]
    movs	r0, #1
    b	.L_skip_4
    .ltorg
.L_case_7:
    add	r0, r5, #0
    add	r1, r7, #0
    bl	F_08076098
    b	.L_skip_9
.L_case_4:
    movs	r6, #0
    ldr	r0, =Duelist
    mov	sl, r0
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r0, sl
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    ldr	r2, =DUELIST_SIZE + Duelist_deck_count
    add	r2, sl
    movs	r0, #63
    ldrb	r3, [r2, #0]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_skip_10
    mov	r9, sl
    ldr	r0, =card_stats
    mov	r8, r0
.L_loop:
    ldr	r0, =DUELIST_SIZE + Duelist_hand
    add	r0, r9
    add	r0, r6, r0
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    lsr	r0, r2, #15
    add	r0, r8
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_11
    lsr	r0, r2, #15
    add	r0, r8
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #6
    bne	.L_skip_11
    movs	r0, #1
    add	r1, r4, #0
    bl	CanActivateOutsideChain
    cmp	r0, #0
    beq	.L_skip_11
    add	r0, r5, #0
    add	r1, r7, #0
    add	r2, r4, #0
    bl	F_08075E6C
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    add	r6, #1
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r0, sl
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    movs	r0, #63
    ldr	r2, =Duelist + DUELIST_SIZE + Duelist_deck_count
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
.L_skip_10:
    movs	r6, #5
    ldr	r3, =Duelist
    mov	r8, r3
.L_loop_2:
    ldr	r0, =TargetSelect - Duelist + TargetSelect_field + 0xB
    add	r0, r8
    add	r0, r6, r0
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_13
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_13
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    mov	r2, r8
    add	r1, r0, r2
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_13
    ldr	r3, =card_stats
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    lsr	r0, r2, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_13
    lsr	r0, r2, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #6
    bne	.L_skip_13
    movs	r0, #1
    add	r1, r4, #0
    bl	CanActivateOutsideChain
    cmp	r0, #0
    beq	.L_skip_13
    add	r0, r5, #0
    add	r1, r7, #0
    add	r2, r4, #0
    bl	F_08075E6C
    cmp	r0, #0
    beq	.L_skip_13
    b	.L_skip_12
.L_skip_13:
    add	r6, #1
    cmp	r6, #9
    ble	.L_loop_2
    b	.L_skip_2
    .ltorg
.L_case_5:
    movs	r6, #0
    ldr	r3, =Duelist
    mov	r9, r3
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    ldr	r2, =DUELIST_SIZE + Duelist_deck_count
    add	r2, r9
    movs	r0, #63
    ldrb	r3, [r2, #0]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_skip_14
    mov	r8, r9
    mov	sl, r2
.L_loop_3:
    ldr	r0, =DUELIST_SIZE + Duelist_hand
    add	r0, r8
    add	r0, r6, r0
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_4867
    cmp	r1, r0
    beq	.L_skip_15
    cmp	r1, r0
    bgt	.L_skip_16
    sub	r0, #30
    cmp	r1, r0
    beq	.L_skip_15
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r0, =CARD_POWER_BOND
    cmp	r1, r0
    bne	.L_skip_17
.L_skip_15:
    movs	r0, #1
    add	r1, r4, #0
    bl	CanActivateOutsideChain
    cmp	r0, #0
    beq	.L_skip_17
    add	r0, r5, #0
    add	r1, r7, #0
    add	r2, r4, #0
    bl	BuildDedupedTargetList
    cmp	r0, #0
    beq	.L_skip_17
    b	.L_skip_12
.L_skip_17:
    add	r6, #1
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    movs	r0, #63
    mov	r2, sl
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop_3
.L_skip_14:
    bl	GetFieldSpell
    ldr	r1, =CARD_FUSION_GATE
    cmp	r0, r1
    beq	.L_skip_18
    b	.L_skip_2
.L_skip_18:
    add	r4, sp, #48
    movs	r0, #1
    ldrb	r3, [r4, #0]
    orr	r0, r3
    strb	r0, [r4, #0]
    bl	GetFieldSpellLocation
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r1, =0xFFFFFE01
    ldrh	r2, [r4, #0]
    and	r1, r2
    orr	r1, r0
    strh	r1, [r4, #0]
    ldr	r0, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_19
    cmp	r0, #4
    beq	.L_skip_19
    b	.L_skip_2
.L_skip_19:
    add	r0, r4, #0
    movs	r1, #0
    bl	ConditionFusion
    cmp	r0, #0
    bne	.L_skip_20
    b	.L_skip_2
.L_skip_20:
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    add	r1, r7, #0
    bl	BuildDedupedTargetList
    cmp	r0, #0
    bne	.L_skip_21
    b	.L_skip_2
.L_skip_21:
    ldrh	r4, [r4, #0]
    lsr	r0, r4, #1
    b	.L_skip_22
    .ltorg
.L_case_6:
    movs	r6, #0
    ldr	r1, =Duelist
    mov	r9, r1
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    ldr	r2, =DUELIST_SIZE + Duelist_deck_count
    add	r2, r9
    movs	r0, #63
    ldrb	r3, [r2, #0]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_skip_23
    b	.L_skip_2
.L_skip_23:
    mov	r8, r9
    mov	sl, r2
.L_loop_4:
    ldr	r0, =DUELIST_SIZE + Duelist_hand
    add	r0, r8
    add	r0, r6, r0
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DRAGONS_MIRROR
    cmp	r1, r0
    bgt	.L_skip_24
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_24
    movs	r0, #1
    add	r1, r4, #0
    bl	CanActivateOutsideChain
    cmp	r0, #0
    beq	.L_skip_24
    add	r0, r5, #0
    add	r1, r7, #0
    add	r2, r4, #0
    bl	BuildDedupedTargetList
    cmp	r0, #0
    beq	.L_skip_24
    b	.L_skip_12
.L_skip_24:
    add	r6, #1
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    movs	r0, #63
    mov	r2, sl
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop_4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r1, #127
    mov	r0, r8
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    mov	r1, r8
    lsr	r2, r1, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_XYZ_DRAGON_CANNON
    cmp	r1, r0
    beq	.L_skip_25
    cmp	r1, r0
    bgt	.L_skip_26
    ldr	r0, =CARD_VALKYRION_THE_MAGNA_WARRIOR
    cmp	r1, r0
    beq	.L_skip_27
    cmp	r1, r0
    bgt	.L_skip_28
    ldr	r0, =CARD_ORD_4380
    cmp	r1, r0
    beq	.L_skip_29
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    ldr	r0, =CARD_XY_DRAGON_CANNON
    cmp	r1, r0
    beq	.L_skip_25
    b	.L_skip_2
    .ltorg
.L_skip_26:
    ldr	r0, =CARD_XZ_TANK_CANNON
    cmp	r1, r0
    bge	.L_skip_30
    b	.L_skip_2
.L_skip_30:
    add	r0, #1
    cmp	r1, r0
    ble	.L_skip_25
    ldr	r0, =CARD_ARCHLORD_ZERATO
    cmp	r1, r0
    beq	.L_skip_31
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    add	r0, r5, #0
    add	r1, r7, #0
    bl	FindGateGuardianMaterials
    b	.L_skip_9
.L_skip_27:
    add	r0, r5, #0
    add	r1, r7, #0
    bl	FindValkyrionMaterials
    b	.L_skip_9
.L_skip_25:
    add	r0, r5, #0
    add	r1, r7, #0
    bl	FindUnionFusionMaterials
.L_skip_9:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_4
.L_skip_31:
    movs	r0, #121
    neg	r0, r0
    ldrb	r2, [r7, #3]
    and	r0, r2
    strb	r0, [r7, #3]
    movs	r6, #0
    mov	r8, r4
.L_loop_5:
    ldr	r1, =TargetSelect - Duelist + TargetSelect_field + 0xB
    add	r0, r3, r1
    add	r0, r6, r0
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_32
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_32
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r5, r0, r3
    ldrh	r2, [r5, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =CARD_WARRIOR_OF_ZERA
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_32
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #255
    str	r3, [sp, #72]
    bl	CanTributeCard
    lsl	r0, r0, #16
    ldr	r3, [sp, #72]
    cmp	r0, #0
    beq	.L_skip_32
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_32
    b	.L_skip_33
.L_skip_32:
    add	r6, #1
    cmp	r6, #4
    ble	.L_skip_34
    b	.L_skip_2
.L_skip_34:
    movs	r0, #120
    ldrb	r1, [r7, #3]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loop_5
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_9:
    add	r0, sp, #24
    ldr	r1, [sp, #24]
    ldr	r2, =0xFFF81FFF
    and	r1, r2
    str	r1, [sp, #24]
    movs	r1, #0
    movs	r2, #1
    mov	r3, sp
    bl	F_080731B8
    add	r5, r0, #0
    movs	r6, #0
    cmp	r6, r5
    blt	.L_skip_35
    b	.L_skip_2
.L_skip_35:
    ldr	r2, =Duelist
    mov	sl, r2
    mov	r4, sp
.L_loop_7:
    ldrb	r1, [r4, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    ldr	r3, =Duelist
    add	r2, r2, r3
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_AUTONOMOUS_ACTION_UNIT
    mov	r9, r4
    cmp	r1, r0
    beq	.L_skip_36
    cmp	r1, r0
    bgt	.L_skip_37
    ldr	r0, =CARD_PREMATURE_BURIAL
    cmp	r1, r0
    beq	.L_skip_36
    cmp	r1, r0
    bgt	.L_skip_38
    sub	r0, #124
    b	.L_skip_39
    .ltorg
.L_skip_38:
    ldr	r0, =0x0000137D
    b	.L_skip_39
    .ltorg
.L_skip_37:
    ldr	r0, =CARD_RE_FUSION
    cmp	r1, r0
    bgt	.L_skip_40
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_36
    sub	r0, #201
.L_skip_39:
    cmp	r1, r0
    beq	.L_skip_36
    b	.L_skip_41
    .ltorg
.L_skip_40:
    ldr	r0, =CARD_HERO_SIGNAL
    cmp	r1, r0
    bne	.L_skip_41
.L_skip_36:
    ldrb	r1, [r4, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, sl
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    movs	r0, #1
    movs	r2, #0
    bl	CountEffectCandidates
    add	r3, r0, #0
    movs	r2, #0
    cmp	r2, r3
    bge	.L_skip_41
    ldr	r1, =DuelState
.L_loop_6:
    ldr	r0, [r1, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    cmp	r0, r8
    beq	.L_skip_42
    add	r1, #4
    add	r2, #1
    cmp	r2, r3
    blt	.L_loop_6
.L_skip_41:
    add	r4, #1
    add	r6, #1
    cmp	r6, r5
    blt	.L_loop_7
    b	.L_skip_2
    .ltorg
.L_skip_12:
    strb	r4, [r7, #2]
    movs	r0, #1
    b	.L_skip_4
.L_skip_33:
    movs	r0, #121
    neg	r0, r0
    ldrb	r3, [r7, #3]
    and	r0, r3
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r7, #3]
    movs	r1, #208
    lsl	r1, r1, #4
    add	r0, r1, #0
    orr	r4, r0
    strh	r4, [r7, #4]
    movs	r0, #1
    b	.L_skip_4
.L_skip_42:
    mov	r2, r9
    ldrb	r0, [r2, #0]
.L_skip_22:
    strb	r0, [r7, #2]
    movs	r0, #1
    b	.L_skip_4
.L_skip_2:
    movs	r0, #0
.L_skip_4:
    add	sp, #76
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
