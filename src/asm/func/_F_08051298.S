.file "_F_08051298.S"
.thumb
F_08051298:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r4, =0xFFFFFE00
    add	sp, r4
    add	r5, r0, #0
    ldr	r6, =PlayerDuelData
    ldr	r0, =0x00005637
    add	r0, r0, r6
    mov	r9, r0
    ldrb	r2, [r0, #0]
    lsr	r1, r2, #7
    ldr	r3, =0x00005638
    add	r3, r3, r6
    mov	r8, r3
    movs	r7, #127
    add	r0, r7, #0
    ldrb	r4, [r3, #0]
    and	r0, r4
    lsl	r4, r0, #1
    orr	r4, r1
    cmp	r4, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r4, #1
    bgt	.L_skip_3
    cmp	r4, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r4, #10
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_5
.L_skip_4:
    add	r0, r5, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r4, #128
    add	r0, r5, #0
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r6, r1, r6
    ldr	r1, [r6, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r5, #0
    bl	F_080510E8
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r1, [r6, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
.L_loop:
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    lsl	r2, r5, #16
    lsr	r2, r2, #16
    add	r1, r5, #0
    bl	F_080184C0
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r1, [r6, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    add	r0, r5, #0
    bl	F_08051088
    add	r2, r0, #0
    ldr	r1, =upkeep_costs
    lsl	r0, r2, #2
    add	r7, r0, r1
    ldrb	r1, [r7, #1]
    lsr	r0, r1, #6
    cmp	r0, #1
    beq	.L_skip_10
    cmp	r0, #1
    bgt	.L_skip_11
    cmp	r0, #0
    beq	.L_skip_12
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    cmp	r0, #2
    beq	.L_skip_14
    b	.L_skip_13
.L_skip_12:
    add	r5, sp, #256
    ldr	r4, =str_you_must_pay_6_d_7_lp_to_maintain_5_s_7
    ldrh	r6, [r6, #36]
    lsl	r0, r6, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    add	r0, r5, #0
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    ldrh	r2, [r7, #2]
    mov	r0, sp
    add	r1, r5, #0
    bl	F_080E1FF0
    mov	r0, sp
    bl	AskYesOrNoQuestion
    b	.L_skip_15
    .ltorg
.L_skip_10:
    add	r5, sp, #256
    ldr	r4, =str_will_you_offer_a_monster_on_your_field_t_2
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    add	r5, sp, #256
    ldr	r4, =str_you_must_remove_1_spell_counter_to_maint
.L_skip_16:
    ldrh	r6, [r6, #36]
    lsl	r0, r6, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    add	r0, r5, #0
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    add	r0, r5, #0
    bl	AskYesOrNoQuestion
    b	.L_skip_15
    .ltorg
.L_skip_13:
    ldr	r4, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    add	r1, r5, #0
    and	r1, r0
    asr	r1, r1, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    b	.L_loop
    .ltorg
.L_skip_9:
    ldr	r1, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r4, =0x0000F057
    ldr	r0, =CARD_ARMOR_EXE
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    bl	F_08026E60
    add	r0, r7, #0
    mov	r3, r9
    ldrb	r3, [r3, #0]
    and	r0, r3
    mov	r4, r9
    strb	r0, [r4, #0]
    movs	r0, #128
    neg	r0, r0
    mov	r5, r8
    ldrb	r5, [r5, #0]
    and	r0, r5
    movs	r1, #5
    orr	r0, r1
    mov	r1, r8
    strb	r0, [r1, #0]
.L_loop_2:
    movs	r0, #0
    b	.L_skip_18
    .ltorg
.L_skip_17:
    add	r0, r5, #0
    bl	F_080511D4
    ldr	r1, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r1, r1, r2
    strh	r0, [r1, #0]
.L_skip_15:
    ldr	r3, =PlayerDuelData
    ldr	r4, =0x00005637
    add	r6, r3, r4
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #7
    ldr	r1, =0x00005638
    add	r3, r3, r1
    movs	r4, #127
    add	r1, r4, #0
    ldrb	r2, [r3, #0]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r0
    add	r1, #1
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    movs	r0, #1
    and	r2, r0
    lsl	r2, r2, #7
    add	r0, r4, #0
    and	r0, r5
    orr	r0, r2
    strb	r0, [r6, #0]
    lsr	r1, r1, #17
    and	r1, r4
    movs	r0, #128
    neg	r0, r0
    ldrb	r4, [r3, #0]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r3, #0]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r1, =UnkRam_02020630
    movs	r5, #179
    lsl	r5, r5, #3
    add	r0, r1, r5
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    bge	.L_loop_2
    ldr	r0, =PromptState
    ldr	r3, =0x000005A2
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    ldr	r4, =PromptState_unk_816_0
    add	r0, r0, r4
    strh	r1, [r0, #0]
    movs	r0, #128
    orr	r0, r2
    mov	r5, r9
    strb	r0, [r5, #0]
    movs	r0, #128
    neg	r0, r0
    mov	r1, r8
    ldrb	r1, [r1, #0]
    and	r0, r1
    mov	r2, r8
    strb	r0, [r2, #0]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r5, #0
    bl	F_08051088
    add	r2, r0, #0
    ldr	r0, =PromptState
    ldr	r3, =PromptState_unk_816_0
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_19
    add	r0, r5, #0
    and	r0, r7
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    add	r1, r5, #0
    and	r1, r0
    asr	r1, r1, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r6
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r1, =upkeep_costs
    lsl	r0, r2, #2
    add	r0, r0, r1
    mov	ip, r0
    ldrb	r1, [r0, #1]
    lsr	r0, r1, #6
    cmp	r0, #1
    beq	.L_skip_20
    cmp	r0, #1
    bgt	.L_skip_21
    cmp	r0, #0
    beq	.L_skip_22
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    cmp	r0, #2
    beq	.L_skip_23
    b	.L_skip_5
.L_skip_22:
    add	r0, r5, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r5, r0
    asr	r3, r5, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r3
    add	r1, r1, r2
    add	r1, r1, r6
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    ldrh	r1, [r2, #2]
    bl	F_0801ABD0
    b	.L_skip_24
    .ltorg
.L_skip_20:
    add	r0, r5, #0
    and	r0, r7
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    add	r1, r5, #0
    and	r1, r0
    asr	r1, r1, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r6
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r5, #0
    movs	r2, #3
    add	r3, r5, #0
    bl	F_08026B74
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    add	r0, r5, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r5, r0
    asr	r3, r5, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r3
    add	r1, r1, r2
    add	r1, r1, r6
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #1
    bl	F_08026CD0
.L_skip_24:
    mov	r5, r9
    ldrb	r3, [r5, #0]
    lsr	r0, r3, #7
    add	r1, r7, #0
    mov	r2, r8
    ldrb	r2, [r2, #0]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r0
    add	r1, #1
    and	r4, r1
    lsl	r2, r4, #7
    add	r0, r7, #0
    and	r0, r3
    orr	r0, r2
    strb	r0, [r5, #0]
    lsr	r1, r1, #1
    and	r1, r7
    movs	r0, #128
    neg	r0, r0
    mov	r3, r8
    ldrb	r3, [r3, #0]
    and	r0, r3
    orr	r0, r1
    mov	r4, r8
    strb	r0, [r4, #0]
    b	.L_loop_2
    .ltorg
.L_skip_5:
    movs	r0, #1
.L_skip_18:
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
