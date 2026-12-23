.file "_F_0806A8D8.S"
.thumb
F_0806A8D8:
    push	{r4, r5, lr}
    ldr	r2, =Duelist
    ldr	r0, =0x00005654
    add	r4, r2, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unk_46
    add	r0, r2, r3
    strh	r1, [r0, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =str_select_card_type
.ifdef REGION_JP
    ldr	r5, =0x000013C4
.else
    ldr	r5, =0x00001408
.endif
    add	r1, r0, r5
.ifdef REGION_JP
    ldr	r3, =0x0000147C
.else
    ldr	r3, =0x000014BC
.endif
    add	r2, r0, r3
.ifdef REGION_JP
    add	r5, #180
.else
    add	r5, #174
.endif
    add	r3, r0, r5
    bl	AskMultiple
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
