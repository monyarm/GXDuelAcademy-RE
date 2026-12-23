.file "selectTargetMystikWok.S"
.thumb
SelectTargetMystikWok:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r5, r0, r1
    ldr	r0, [r5, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    ldr	r0, =PromptState
    ldr	r2, =PromptState_answer
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    add	r0, r6, #0
    bl	AddEffectTarget
    ldr	r3, =Duelist
    mov	r9, r3
    ldrb	r2, [r6, #9]
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mov	r8, r2
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    mov	r0, r9
    add	r2, r1, r0
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_3
    mov	r0, r9
    add	r0, #40
    add	r0, r1, r0
    ldr	r1, [r0, #0]
    add	r0, r6, #0
    bl	AddEffectTargetU16
    ldrb	r2, [r6, #9]
    add	r0, r5, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    mov	r0, r9
    add	r0, #44
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    add	r0, r6, #0
    bl	AddEffectTargetU16
    b	.L_skip_4
    .ltorg
.L_skip:
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r6, #8]
    and	r0, r3
    strb	r0, [r6, #8]
    ldr	r0, =str_select_monster_to_offer_as_a_tribute
    bl	AskQuestion
    b	.L_skip_5
    .ltorg
.L_skip_2:
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    movs	r1, #3
    bl	CanTributeCard
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    add	r0, r6, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =str_will_you_target_atk_or_def
.ifdef REGION_JP
    ldr	r2, =0x00000CD6
    add	r1, r0, r2
    ldr	r3, =0x00000CDE
.else
    ldr	r2, =0x00000D92
    add	r1, r0, r2
    ldr	r3, =0x00000D96
.endif
    add	r2, r0, r3
    movs	r3, #0
    bl	AskMultiple
.L_skip_5:
    ldr	r2, [r5, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
.L_skip_6:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_7:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_6
.L_skip_3:
    ldr	r4, =card_stats
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #1
    add	r0, r6, #0
    bl	AddEffectTargetU16
    ldrb	r2, [r6, #9]
    add	r0, r5, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    ldr	r1, =CardStats_def_MASK
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #1
    add	r0, r6, #0
    bl	AddEffectTargetU16
.L_skip_4:
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldrb	r1, [r6, #9]
    ldr	r5, =Duelist
    ldrh	r6, [r6, #0]
    lsl	r4, r6, #23
    lsr	r3, r4, #24
    movs	r2, #127
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    lsr	r4, r4, #24
    movs	r2, #128
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r4, =DUELIST_SIZE
    mul	r2, r4
    add	r3, r3, r2
    add	r3, r3, r5
    ldrh	r3, [r3, #36]
    lsl	r2, r3, #17
    lsr	r2, r2, #17
    bl	TributeCard
    movs	r0, #1
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
