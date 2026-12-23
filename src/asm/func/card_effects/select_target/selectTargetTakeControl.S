.file "selectTargetTakeControl.S"
.thumb
SelectTargetTakeControl:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    ldr	r0, [r5, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldrb	r1, [r5, #0]
    movs	r7, #1
    add	r0, r7, #0
    and	r0, r1
    add	r6, r1, #0
    cmp	r0, #0
    beq	.L_skip_3
    movs	r2, #1
    neg	r2, r2
    add	r0, r5, #0
    movs	r1, #1
    bl	F_08072D44
    add	r1, r0, #0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    cmp	r1, #255
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    add	r0, r5, #0
    bl	SelectEffectTarget
    b	.L_skip_2
    .ltorg
.L_skip_3:
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SNATCH_STEAL
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #251
    cmp	r1, r0
    beq	.L_skip_9
    add	r0, #213
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_ORD_5222
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_11
    sub	r0, #187
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r0, =0x000018C6
.L_skip_10:
    cmp	r1, r0
    beq	.L_skip_12
    b	.L_skip_13
    .ltorg
.L_skip_9:
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    sub	r0, r7, r0
    movs	r1, #0
    movs	r2, #0
    bl	F_08010C10
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_skip_2
.L_skip_14:
    ldr	r0, =str_select_1_opponents_monster_to_switch_co
    bl	AskQuestion
    b	.L_skip_15
    .ltorg
.L_skip_12:
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #0
    movs	r2, #0
    bl	F_08010C10
    cmp	r0, #0
    bne	.L_skip_16
    b	.L_skip_2
.L_skip_16:
    ldr	r0, =str_select_and_gain_control_of_1_opponents_2
    bl	AskQuestion
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #1
    movs	r2, #0
    bl	F_08010C10
    cmp	r0, #0
    bne	.L_skip_17
    b	.L_skip_2
.L_skip_17:
    ldr	r0, =str_select_and_gain_control_of_1_opponents
    bl	AskQuestion
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #0
    movs	r2, #0
    bl	F_08010C10
    cmp	r0, #0
    bne	.L_skip_18
    b	.L_skip_2
.L_skip_18:
    ldr	r0, =str_select_opponents_monster_as_a_target
    bl	AskQuestion
.L_skip_15:
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_19
    .ltorg
.L_skip_6:
    ldr	r4, [pc, #68]
    ldr	r3, =Duelist
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SNATCH_STEAL
    cmp	r1, r0
    beq	.L_skip_20
    cmp	r1, r0
    bgt	.L_skip_21
    sub	r0, #223
    cmp	r1, r0
    beq	.L_skip_20
    cmp	r1, r0
    bgt	.L_skip_22
    sub	r0, #28
    b	.L_skip_23
    .ifdef REGION_JP
    strh	r4, [r4, #4]
    .else
    strh	r4, [r4, #48]
    .endif
    lsr	r2, r7, #1
    .ltorg
.L_skip_22:
    ldr	r0, =0x000012FC
    b	.L_skip_23
    .ltorg
.L_skip_21:
    ldr	r0, =CARD_ORD_5222
    cmp	r1, r0
    beq	.L_skip_20
    cmp	r1, r0
    bgt	.L_skip_24
    sub	r0, #187
.L_skip_23:
    cmp	r1, r0
    beq	.L_skip_25
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    ldr	r0, =CARD_RESHEF_THE_DARK_BEING
    cmp	r1, r0
    bne	.L_skip_26
.L_skip_25:
    movs	r2, #240
    lsl	r2, r2, #16
    mov	ip, r2
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    movs	r0, #224
    lsl	r0, r0, #16
    mov	ip, r0
.L_skip_26:
    mov	r0, ip
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    ldr	r1, =UnkRam_02019EE0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_27
    ldr	r0, =SysState
    ldr	r2, =SysState_unk_20A
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #CYBER_END_DUEL
    bne	.L_skip_27
    cmp	r4, #131
    beq	.L_skip_27
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_19
    .ltorg
.L_skip_27:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_28
    add	r0, r5, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_28
.L_skip_2:
    movs	r0, #1
    b	.L_return
.L_skip_28:
    movs	r0, #3
    bl	PlaySfx
.L_skip_19:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
