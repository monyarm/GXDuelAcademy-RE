.file "effectHeartOfTheUnderdog.S"
.thumb
EffectHeartOfTheUnderdog:
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, [r4, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #176
    lsl	r1, r1, #6
    cmp	r0, r1
    bne	.L_skip
    ldr	r5, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip
    ldr	r0, =str_will_you_draw_again
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r1, [r4, #4]
    bl	F_0801AAA4
    ldr	r1, =EffectContext_unk_544_0
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #1
    cmp	r0, #1
    bls	.L_skip_3
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #1
    bl	DrawCards
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r2, =Duelist
    ldr	r0, =0x00005634
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r2, #0]
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
