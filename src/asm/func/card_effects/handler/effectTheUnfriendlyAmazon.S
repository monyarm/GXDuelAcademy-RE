.file "effectTheUnfriendlyAmazon.S"
.thumb
EffectTheUnfriendlyAmazon:
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r4, r0, #0
    ldr	r0, [r4, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #148
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_3
    cmp	r0, #128
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    movs	r5, #0
    ldr	r6, =PlayerDuelData
.L_loop:
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_5
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    cmp	r1, r0
    beq	.L_skip_5
    add	r2, r0, #0
    add	r0, r1, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_6
    ldrh	r4, [r4, #0]
    lsl	r3, r4, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r6
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    ldr	r1, =str_will_you_offer_a_monster_on_your_field_t_2
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
.L_loop_2:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    bl	F_080184C0
    b	.L_skip_2
.L_skip_3:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loop_2
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r3, r4, #23
    lsr	r1, r3, #24
    add	r3, r1, #0
    movs	r2, #3
    bl	F_08026B74
    movs	r0, #126
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    strh	r1, [r0, #0]
    movs	r0, #126
    b	.L_skip_7
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_7:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
