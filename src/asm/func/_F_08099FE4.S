.file "_F_08099FE4.S"
.thumb
F_08099FE4:
    push	{lr}
    ldr	r2, =DuelFieldState
    ldrh	r1, [r2, #10]
    cmp	r1, #1
    beq	.L_skip
    cmp	r1, #1
    bgt	.L_skip_2
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r1, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_20_0 + 0x1
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r0, #9
    bhi	.L_skip_6
    ldr	r1, =str_start_over
    .ifdef REGION_JP
    ldr	r0, =0x00000DA4
    .else
    ldr	r0, =0x00000DB4
    .endif
    add	r2, r1, r0
    add	r3, r1, #0
    .ifdef REGION_JP
    add	r3, #80
    .else
    add	r3, #66
    .endif
    movs	r0, #0
    bl	AskMultiple
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r1, =str_surrender_2
    .ifdef REGION_JP
    ldr	r0, =0xFFFFF2AC
    .else
    ldr	r0, =0xFFFFF28E
    .endif
    add	r2, r1, r0
    movs	r0, #0
    bl	AskBinaryQuestion
.L_skip_7:
    ldr	r1, =DuelFieldState
    ldrh	r0, [r1, #10]
    add	r0, #1
    strh	r0, [r1, #10]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =PromptState
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_4
    movs	r0, #2
    strh	r0, [r2, #10]
    b	.L_skip_4
    .ltorg
.L_skip_5:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unk_20_0 + 0x1
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r0, #9
    bhi	.L_skip_8
    cmp	r1, #1
    beq	.L_skip_9
    cmp	r1, #1
    bgt	.L_skip_10
    cmp	r1, #0
    beq	.L_skip_11
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    cmp	r1, #2
    beq	.L_skip_12
    b	.L_skip_4
.L_skip_11:
    bl	F_08005E0C
.L_skip_12:
    movs	r0, #1
    b	.L_return
.L_skip_8:
    cmp	r1, #0
    beq	.L_skip_12
    cmp	r1, #1
    bne	.L_skip_4
.L_skip_9:
    bl	SurrenderDuel
    b	.L_skip_12
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
