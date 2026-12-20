.file "effectCathedralOfNobles.S"
.thumb
EffectCathedralOfNobles:
    push	{r4, r5, lr}
    add	r1, r0, #0
    movs	r0, #30
    ldrb	r2, [r1, #1]
    and	r0, r2
    cmp	r0, #12
    bne	.L_skip
    movs	r0, #8
    ldrb	r3, [r1, #2]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r2, [r0, #0]
    cmp	r2, #126
    beq	.L_skip_2
    cmp	r2, #126
    bgt	.L_skip_3
    cmp	r2, #125
    beq	.L_skip_4
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r2, #127
    beq	.L_skip_5
    cmp	r2, #128
    bne	.L_skip
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldrb	r3, [r1, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r1, [r1, #0]
    lsl	r3, r1, #23
    lsr	r1, r3, #24
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =DUELIST_SIZE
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
.L_skip_2:
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #125
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, =0x00008024
.L_skip_6:
    add	r0, r1, #0
    bl	QueueAction
    movs	r0, #100
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
