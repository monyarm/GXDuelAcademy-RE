.file "selectTargetBlastMagician.S"
.thumb
SelectTargetBlastMagician:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #256
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r6, r0, r1
    ldr	r2, [r6, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r0, =str_select_monster_to_destroy
    bl	AskQuestion
.L_loop:
    ldr	r2, [r6, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r6, #0]
    b	.L_skip_4
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_6:
    ldr	r0, [pc, #84]
    bl	PickFieldLocation
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_4
.L_skip_7:
    ldr	r7, =Duelist
    ldr	r1, =0x00005668
    add	r0, r7, r1
    ldrb	r4, [r0, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r0, r7, #0
    add	r0, #40
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    ldr	r1, =0x000002BB
    add	r0, r0, r1
    add	r1, #1
    bl	__udivsi3
    add	r2, r0, #0
    ldr	r1, =str_you_must_remove_6_d_7_spell_counters_to
    mov	r0, sp
    bl	ReplaceNumberInTemplate
    mov	r0, sp
    bl	AskYesOrNoQuestion
    b	.L_loop
    .hword 0x0000
    lsl	r6, r7, #3
    lsl	r6, r7, #3
    .ltorg
.L_skip_8:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_4
.L_skip_5:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r4, =Duelist
    ldr	r1, =0x00005668
    add	r0, r4, r1
    ldrb	r6, [r0, #0]
    add	r0, r5, #0
    add	r1, r6, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r0, r4, #0
    add	r0, #40
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    ldr	r1, =0x000002BB
    add	r0, r0, r1
    add	r1, #1
    bl	__udivsi3
    add	r4, r0, #0
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    add	r1, r4, #0
    bl	RemoveSpellCounters
    add	r0, r5, #0
    add	r1, r4, #0
    bl	AddEffectTarget
    add	r0, r5, #0
    add	r1, r6, #0
    bl	SelectEffectTarget
    movs	r0, #1
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC03FF
    and	r1, r2
    str	r1, [r0, #0]
.L_skip_4:
    movs	r0, #0
.L_skip_10:
    add	sp, #256
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
