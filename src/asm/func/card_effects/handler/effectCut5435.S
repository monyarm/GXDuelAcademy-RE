.file "effectCut5435.S"
.thumb
EffectCut5435:
@ used only by cut card 5435 (Call of the Mummy); names from the Konami card id (YGOPRODeck)
    push	{lr}
    sub	sp, #256
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip_3
    add	r0, r1, #0
    movs	r1, #0
    bl	ConditionCut5435
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =str_select_5_s_7_monster_to_special_summon_f
.ifdef REGION_JP
    ldr	r0, =0x00003AB2
.else
    ldr	r0, =0x00003942
.endif
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
.L_loop:
    movs	r0, #127
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop
.L_skip_3:
    movs	r0, #1
    ldrb	r2, [r1, #0]
    and	r0, r2
    movs	r2, #60
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =0x0000803C
.L_skip_5:
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	QueueActionParams
.L_skip:
    movs	r0, #0
.L_skip_4:
    add	sp, #256
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
