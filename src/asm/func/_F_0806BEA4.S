.file "_F_0806BEA4.S"
.thumb
F_0806BEA4:
    push	{r4, r5, lr}
    add	r5, r0, #0
    lsl	r2, r2, #16
    lsr	r3, r2, #16
    ldr	r0, =Duelist
    ldr	r1, =0x00005654
    add	r4, r0, r1
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    ldr	r4, =DuelState
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #2
    bl	QueueActionParam
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    add	r0, r5, #0
    movs	r2, #255
    bl	MoveCardToGraveyard
.L_loop:
    movs	r0, #36
    cmp	r5, #0
    beq	.L_skip_3
    ldr	r0, =0x00008024
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =0x00001531
    add	r0, r5, #0
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    beq	.L_loop
    ldr	r0, =str_select_spell_card_in_your_deck_to_discar
    bl	AskQuestion
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r2, =0x00001531
    add	r0, r5, #0
    movs	r1, #18
    bl	FusionSummonDialogue
.L_skip_4:
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_3:
    bl	QueueAction
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
