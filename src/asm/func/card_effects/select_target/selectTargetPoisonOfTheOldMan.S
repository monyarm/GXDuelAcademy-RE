.file "selectTargetPoisonOfTheOldMan.S"
.thumb
SelectTargetPoisonOfTheOldMan:
    push	{r4, lr}
    add	r3, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =PromptState
    ldr	r2, =PromptState_answer
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    add	r0, r3, #0
    bl	AddEffectTarget
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r3, #8]
    and	r0, r1
    strb	r0, [r3, #8]
    ldr	r0, =str_select_effect_to_activate
    .ifdef REGION_JP
    ldr	r2, =0x00000B08
    .else
    ldr	r2, =0x00000B42
    .endif
    add	r1, r0, r2
    .ifdef REGION_JP
    ldr	r3, =0x000009B8
    .else
    ldr	r3, =0x000009C6
    .endif
    add	r2, r0, r3
    movs	r3, #0
    bl	AskMultiple
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
