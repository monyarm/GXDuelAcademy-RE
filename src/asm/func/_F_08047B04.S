.file "_F_08047B04.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #126
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r6, #126
    bgt	.L_skip_5
    cmp	r6, #125
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_2
    .ltorg
.L_skip_5:
    cmp	r6, #127
    beq	.L_skip_8
    cmp	r6, #128
    beq	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r4, =card_number_to_id
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    ldrh	r1, [r7, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    mov	r8, r1
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    add	r1, r6, #0
    and	r1, r3
    lsr	r1, r1, #7
    ldr	r5, =0x00002B08
    mul	r1, r5
    add	r2, r2, r1
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r4
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bne	.L_skip_10
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    ldr	r0, =str_there_is_no_card_you_can_special_summon
    bl	AskQuestion
    b	.L_skip_2
    .ltorg
.L_skip_10:
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r6, r2
    lsr	r0, r6, #7
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    movs	r1, #0
    bl	F_08072ECC
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #126
    b	.L_return
.L_skip_12:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_8:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    and	r1, r6
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =0x00002B08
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
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_4:
    ldr	r0, =DuelState
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #2
    bl	F_08022084
    movs	r0, #125
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r4, =DuelState
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    ldr	r5, =PlayerDuelData
    ldr	r2, [r4, #36]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    movs	r3, #127
    add	r1, r2, #0
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldr	r0, [r0, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #12
    bne	.L_skip_13
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r1, =0x00008024
.L_skip_14:
    add	r0, r1, #0
    bl	F_080220D4
.L_skip_13:
    movs	r0, #100
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r2, [r7, #2]
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    cmp	r2, #0
    beq	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #6
    bge	.L_skip_17
    b	.L_skip_16
.L_skip_17:
    cmp	r0, #8
    ble	.L_skip_18
    cmp	r0, #13
    beq	.L_skip_19
    b	.L_skip_16
.L_skip_18:
    ldr	r0, =EffectContext
    ldr	r3, =0x000007C6
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_20
    cmp	r0, #127
    bgt	.L_skip_21
    cmp	r0, #126
    beq	.L_skip_22
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    cmp	r0, #128
    beq	.L_skip_23
    b	.L_skip_16
.L_skip_23:
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_24
    b	.L_skip_16
.L_skip_24:
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    mov	r8, r2
.L_loop_2:
    movs	r5, #0
    movs	r0, #11
    add	r1, r6, #0
    mul	r1, r0
    ldr	r0, =0x00005610
    add	r0, r8
    add	r4, r1, r0
.L_loop:
    ldrb	r1, [r4, #0]
    cmp	r1, #255
    beq	.L_skip_25
    add	r0, r7, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    add	r4, #1
    add	r5, #1
    cmp	r5, #9
    ble	.L_loop
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_2
    b	.L_skip_16
    .ltorg
.L_skip_20:
    ldr	r0, =PromptState
    ldr	r3, =0x00000816
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_27
    b	.L_skip_16
.L_skip_27:
    ldr	r0, =str_select_card_to_put_spell_counter_on
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    ldr	r0, =0x00EC00EC
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_29
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r7, #0
    add	r1, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_30
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_31
    ldr	r1, =0x00008001
.L_skip_31:
    add	r0, r1, #0
    add	r1, r4, #0
    movs	r2, #1
    bl	DrawDialogueNumber
    add	r0, r4, #0
    bl	F_08019670
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_skip_29
.L_skip_19:
    ldr	r0, =EffectContext
    ldr	r3, =0x000007C6
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #126
    beq	.L_skip_32
    cmp	r0, #126
    bgt	.L_skip_33
    cmp	r0, #10
    beq	.L_skip_34
    cmp	r0, #125
    beq	.L_skip_35
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_33:
    cmp	r0, #127
    beq	.L_skip_36
    cmp	r0, #128
    beq	.L_skip_37
    b	.L_skip_16
.L_skip_37:
    movs	r0, #1
    ldrb	r2, [r7, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_16
    add	r0, r7, #0
    bl	F_08035718
    cmp	r0, #0
    beq	.L_skip_16
    ldr	r0, =str_will_you_set_a_monster_on_the_field
    b	.L_skip_38
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_36:
    ldr	r0, =PromptState
    ldr	r3, =0x00000816
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_16
    add	r0, r7, #0
    bl	F_080318E4
    cmp	r0, #0
    beq	.L_skip_39
    ldr	r0, =str_select_card_in_the_list_to_set_on_the_fi
.L_skip_28:
    bl	AskQuestion
.L_skip_29:
    movs	r0, #126
    b	.L_skip_40
    .ltorg
.L_skip_39:
    ldr	r0, =str_there_is_no_card_that_can_be_the_target
    bl	AskQuestion
    movs	r0, #10
    b	.L_skip_40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_32:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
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
    ldr	r3, =0x00002B08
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
    movs	r0, #125
    b	.L_skip_40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_35:
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    str	r2, [sp, #0]
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSummon
    movs	r0, #10
    b	.L_skip_40
    .ltorg
.L_skip_34:
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_41
    ldr	r1, =0x00008024
.L_skip_41:
    add	r0, r1, #0
    bl	F_080220D4
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    ldr	r0, =str_put_spell_counter_on_the_card
.L_skip_38:
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    movs	r0, #0
.L_skip_40:
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r8, r0
    movs	r0, #8
    mov	r1, r8
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_42
    movs	r1, #0
    ldr	r2, =PlayerDuelData
    mov	r9, r2
.L_loop_4:
    add	r7, r1, #1
    movs	r0, #11
    mul	r1, r0
    ldr	r0, =0x00005610
    add	r0, r9
    add	r5, r1, r0
    movs	r6, #9
.L_loop_3:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_43
    mov	r0, r8
    add	r1, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_43
    add	r0, r4, #0
    bl	F_08019670
.L_skip_43:
    add	r5, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop_3
    add	r1, r7, #0
    cmp	r1, #1
    ble	.L_loop_4
.L_skip_42:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
