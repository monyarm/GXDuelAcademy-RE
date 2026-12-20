.file "promptEffectQuestion.S"
.thumb
PromptEffectQuestion:
    push	{r4, lr}
    sub	sp, #256
    ldr	r1, =UnkRam_02020630
    ldr	r2, =0x0000059A
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    add	r2, r1, #0
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    movs	r0, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =card_number_to_id
    ldr	r3, =0x0000059C
    add	r0, r2, r3
    ldrh	r2, [r0, #0]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x0000111B
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #2
    cmp	r1, r0
    bge	.L_skip_5
    movs	r0, #254
    lsl	r0, r0, #4
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_7
    .ltorg
.L_skip_4:
    ldr	r0, =0x0000148A
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #20
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_ARMOR_EXE
    cmp	r1, r0
    beq	.L_skip_11
    b	.L_skip_7
    .ltorg
.L_skip_5:
    ldr	r4, =str_5_s_7_has_been_selected_as_attack_target_3
    b	.L_skip_12
    .ltorg
.L_skip_6:
    ldr	r4, =str_you_have_received_battle_damage_will_you
    add	r0, r1, #0
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r4, =str_5_s_7_has_been_selected_as_attack_target_2
    b	.L_skip_12
    .ltorg
.L_skip_8:
    ldr	r4, =str_5_s_7_has_been_selected_as_attack_target
.L_skip_12:
    add	r0, r2, #0
.L_skip_13:
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r4, =str_you_must_remove_1_spell_counter_to_maint
    add	r0, r2, #0
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
.L_skip_7:
    ldr	r0, =UnkRam_02020630
    ldr	r1, =0x0000059A
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, =card_number_to_id
    ldr	r3, =0x0000059C
    add	r0, r2, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x0000111B
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #2
    cmp	r1, r0
    bge	.L_skip_16
    movs	r0, #254
    lsl	r0, r0, #4
    b	.L_skip_17
    .ltorg
.L_skip_15:
    ldr	r0, =0x0000148A
    cmp	r1, r0
    beq	.L_skip_16
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #20
.L_skip_17:
    cmp	r1, r0
    beq	.L_skip_16
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_ARMOR_EXE
    cmp	r1, r0
    bne	.L_skip_14
.L_skip_16:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r3, =0x000005A2
    add	r0, r2, r3
    strh	r1, [r0, #0]
    movs	r0, #1
    b	.L_skip_3
    .ltorg
.L_skip_14:
    movs	r0, #0
.L_skip_3:
    add	sp, #256
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
