.file "costTributeMonster.S"
.thumb
CostTributeMonster:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #22
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #10
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_4
.L_skip_3:
    ldrb	r1, [r5, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r3, r5, #23
    lsr	r3, r3, #24
    movs	r1, #255
    movs	r2, #3
    bl	F_08026B74
    ldr	r0, =0xFFFFFC03
    ldrh	r1, [r4, #0]
    and	r0, r1
    movs	r1, #40
    orr	r0, r1
    strh	r0, [r4, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    movs	r0, #181
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_8
    ldr	r0, =CARD_ULTIMATE_BASEBALL_KID
    cmp	r1, r0
    bne	.L_skip_9
.L_skip_8:
    ldr	r0, =str_select_monster_on_the_field_to_send_to_t
    bl	AskQuestion
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =str_select_monster_to_offer_as_a_tribute
    bl	AskQuestion
.L_skip_10:
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    bne	.L_skip_11
    b	.L_skip_4
.L_skip_11:
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    ldr	r0, =0x00005668
    add	r0, r9
    ldrb	r4, [r0, #0]
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    ldr	r1, =card_number_to_id
    mov	sl, r1
    ldrh	r3, [r5, #0]
    lsl	r6, r3, #23
    lsr	r1, r6, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #24
    movs	r0, #128
    mov	r8, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r2
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    movs	r0, #181
    lsl	r0, r0, #5
    cmp	r1, r0
    bne	.L_skip_14
    b	.L_skip_15
.L_skip_14:
    cmp	r1, r0
    bgt	.L_skip_16
    ldr	r0, =CARD_CANNON_SOLDIER
    cmp	r1, r0
    beq	.L_skip_17
    cmp	r1, r0
    bgt	.L_skip_18
    ldr	r0, =CARD_CATAPULT_TURTLE
    cmp	r1, r0
    beq	.L_skip_19
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_TOON_CANNON_SOLDIER
    cmp	r1, r0
    beq	.L_skip_17
    add	r0, #39
    cmp	r1, r0
    bne	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    b	.L_skip_20
    .ltorg
.L_skip_16:
    ldr	r0, =CARD_MAN_THRO_TRO
    cmp	r1, r0
    bne	.L_skip_23
    b	.L_skip_24
.L_skip_23:
    cmp	r1, r0
    bgt	.L_skip_25
    sub	r0, #153
    cmp	r1, r0
    bne	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    ldr	r0, =CARD_ULTIMATE_BASEBALL_KID
    cmp	r1, r0
    bne	.L_skip_28
    b	.L_skip_29
.L_skip_28:
    add	r0, #116
    cmp	r1, r0
    bne	.L_skip_30
    b	.L_skip_31
.L_skip_30:
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    lsl	r2, r3, #23
    b	.L_skip_32
.L_skip_19:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    add	r0, r4, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    mov	r2, r8
    and	r0, r2
    asr	r0, r0, #7
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    mov	r0, r9
    add	r2, r1, r0
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_33
    mov	r0, r9
    add	r0, #40
    add	r0, r1, r0
    ldr	r0, [r0, #0]
    bl	F_080E22EC
    add	r1, r0, #0
    add	r0, r5, #0
    bl	F_080516C8
    b	.L_skip_34
.L_skip_33:
    ldr	r1, =card_stats
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #23
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    bl	F_080E22EC
    add	r1, r0, #0
    add	r0, r5, #0
    bl	F_080516C8
.L_skip_34:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    b	.L_skip_32
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    add	r2, r4, #0
    and	r2, r7
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_35
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    add	r0, r4, #0
    mov	r2, r8
    and	r0, r2
    asr	r0, r0, #7
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_METAL_REFLECT_SLIME
    cmp	r1, r0
    beq	.L_skip_35
    cmp	r1, r0
    bgt	.L_skip_36
    ldr	r0, =CARD_EMBODIMENT_OF_APOPHIS
    cmp	r1, r0
    beq	.L_skip_35
    b	.L_skip_37
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_36:
    ldr	r0, =CARD_ORD_5935
    cmp	r1, r0
    beq	.L_skip_35
    add	r0, #218
    cmp	r1, r0
    bne	.L_skip_37
.L_skip_35:
    add	r0, r5, #0
    movs	r1, #0
    bl	F_080516C8
    b	.L_skip_38
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_37:
    add	r0, r4, #0
    bl	F_080122EC
    add	r1, r0, #0
    add	r0, r5, #0
    bl	F_080516C8
    b	.L_skip_38
.L_skip_22:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CanTargetGravekeepersCannonholder
    cmp	r0, #0
    beq	.L_skip_13
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    b	.L_skip_32
.L_skip_27:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CanTargetAntiAircraftFlower
    cmp	r0, #0
    beq	.L_skip_13
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    b	.L_skip_32
.L_skip_24:
    cmp	r4, #255
    beq	.L_skip_13
    lsr	r2, r6, #24
    add	r0, r4, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_13
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    b	.L_skip_32
.L_skip_29:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CanTargetUltimateBaseballKid
    cmp	r0, #0
    beq	.L_skip_13
.L_skip_38:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	F_08018518
.L_skip_6:
    movs	r0, #1
    b	.L_return
.L_skip_31:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CanTargetCastleGate
    cmp	r0, #0
    beq	.L_skip_13
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    add	r0, r4, #0
    bl	F_080122EC
    add	r1, r0, #0
    add	r0, r5, #0
    bl	F_080516C8
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    b	.L_skip_32
.L_skip_20:
    lsl	r2, r3, #23
    lsr	r0, r2, #24
    cmp	r0, r4
    beq	.L_skip_13
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
.L_skip_32:
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	F_080184EC
    b	.L_skip_6
.L_skip_13:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
