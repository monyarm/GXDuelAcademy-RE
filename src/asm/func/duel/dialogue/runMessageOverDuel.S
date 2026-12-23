.file "runMessageOverDuel.S"
.thumb
RunMessageOverDuel:
    push	{r4, lr}
    ldr	r1, =PromptState
    movs	r0, #1
    ldrb	r2, [r1, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =PromptState_unk_818
    add	r4, r1, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #2
    beq	.L_skip_6
    b	.L_skip_5
.L_skip_4:
    bl	F_08009814
    cmp	r0, #0
    beq	.L_skip_7
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_skip_7
.L_skip_2:
    bl	CheckDuelPhaseValid
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, =UnkRam_02019EE0
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r0, r1, #24
    cmp	r0, #1
    bls	.L_skip_8
    cmp	r0, #8
    bhi	.L_skip_8
    ldr	r1, =Duelist
    ldr	r0, [r1, #4]
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r2, =DUELIST_SIZE + Duelist_unk_4
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_9
.L_skip_8:
    bl	F_08009C94
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_818
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    bl	F_08009824
    cmp	r0, #0
    beq	.L_skip_7
.L_skip_9:
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_skip_7
.L_skip_5:
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_7:
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldr	r3, =deck_pool_table
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r2, r3, #0
    add	r2, #16
    add	r2, r1, r2
    add	r3, #12
    add	r1, r1, r3
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #8
    ldrb	r2, [r2, #0]
    orr	r0, r2
    bx	lr
    .ltorg
