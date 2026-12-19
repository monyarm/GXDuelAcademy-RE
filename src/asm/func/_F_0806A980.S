.file "_F_0806A980.S"
.thumb
F_0806A980:
    push	{r4, lr}
    ldr	r2, =PlayerDuelData
    ldr	r0, =0x00005654
    add	r4, r2, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r3, =UnkRam_020278A6 - PlayerDuelData
    add	r0, r2, r3
    strh	r1, [r0, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    ldr	r1, =0x00005646
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    bl	F_080097C0
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
