.file "_F_0806ACFC.S"
.thumb
F_0806ACFC:
    push	{r4, r5, lr}
    sub	sp, #256
    ldr	r2, =Duelist
    ldr	r0, =0x00005641
    add	r1, r2, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unk_46
    add	r1, r2, r3
    movs	r0, #1
    strh	r0, [r1, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =0x00005654
    add	r5, r2, r0
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unk_46
    add	r0, r2, r3
    strh	r1, [r0, #0]
    movs	r0, #1
    b	.L_skip_2
    .ltorg
.L_skip_3:
    ldr	r4, =str_your_opponent_has_special_summoned_5_s_7
    ldr	r0, =CARD_GILASAURUS
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    movs	r0, #0
.L_skip_2:
    add	sp, #256
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
