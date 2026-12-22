.file "_F_0806B104.S"
.thumb
F_0806B104:
    push	{r4, r5, lr}
    ldr	r4, =0xFFFFFE00
    add	sp, r4
    ldr	r2, =Duelist
    ldr	r1, =0x00005654
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    add	r5, r2, #0
    cmp	r0, #0
    bne	.L_skip
    ldr	r3, =0x00005644
    add	r0, r2, r3
    ldrb	r3, [r0, #0]
    sub	r1, #19
    add	r0, r2, r1
    movs	r2, #5
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #1
    bne	.L_skip_2
    cmp	r3, #255
    beq	.L_skip_3
    movs	r0, #128
    lsr	r1, r3, #7
    sub	r1, r2, r1
    and	r1, r2
    lsl	r1, r1, #7
    and	r1, r0
    movs	r0, #127
    and	r0, r3
    orr	r1, r0
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r1, #255
.L_skip_4:
    add	r3, r1, #0
.L_skip_2:
    ldr	r1, =0x00005644
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    ldr	r4, =str_this_card_destroyed_your_opponent_s_mons
    cmp	r0, #0
    beq	.L_skip_5
    .ifdef REGION_JP
    sub	r4, #30
    .else
    sub	r4, #38
    .endif
.L_skip_5:
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    ldr	r3, =0x00005654
    add	r1, r5, r3
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    movs	r0, #0
    b	.L_skip_6
    .ltorg
.L_skip:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r3, =0x00005656
    add	r0, r2, r3
    strh	r1, [r0, #0]
    movs	r0, #1
.L_skip_6:
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
