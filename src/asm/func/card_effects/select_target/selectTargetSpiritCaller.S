.file "selectTargetSpiritCaller.S"
.thumb
SelectTargetSpiritCaller:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r7, r0, r1
    ldr	r0, [r7, #0]
    lsl	r0, r0, #14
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
    cmp	r0, #2
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r0, #3
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_4
.L_skip_3:
    movs	r0, #16
    neg	r0, r0
    mov	sl, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r4, =card_number_to_id
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    mov	r9, r1
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    mov	r8, r1
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r5
    add	r2, r2, r1
    ldr	r1, =PlayerDuelData
    add	r2, r2, r1
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r4
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    mov	r0, sl
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    movs	r1, #0
    bl	F_08072ECC
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r4, =DuelState
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #2
    bl	F_08022084
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    add	r0, r6, #0
    bl	F_08051650
    b	.L_skip_10
    .ltorg
.L_skip_11:
    ldr	r0, =str_will_you_special_summon_a_monster_to_the
    bl	AskYesOrNoQuestion
    b	.L_skip_12
    .ltorg
.L_skip:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r0, =str_select_monster_in_the_list_to_special_su
    bl	AskQuestion
    b	.L_skip_12
    .ltorg
.L_skip_6:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r2, [r1, #0]
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    b	.L_skip_12
    .ltorg
.L_skip_8:
    ldr	r0, =DuelState
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #2
    bl	F_08022084
.L_skip_12:
    ldr	r2, [r7, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r7, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    ldr	r0, [pc, #28]
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    add	r0, r6, #0
    bl	F_08051650
.L_skip_10:
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldr	r7, [sp, #0]
    lsl	r1, r0, #8
