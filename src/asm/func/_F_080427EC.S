.file "_F_080427EC.S"
.thumb
    push	{r4, r5, lr}
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =EffectContext
    ldr	r5, =0x000007C6
    add	r3, r1, r5
    ldrb	r0, [r3, #0]
    add	r4, r1, #0
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #127
    bgt	.L_skip_3
    cmp	r0, #126
    beq	.L_skip_4
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #128
    bne	.L_skip
    movs	r0, #15
    ldrb	r5, [r2, #8]
    and	r0, r5
    cmp	r0, #1
    bne	.L_skip
    ldr	r5, =0x000007C7
    add	r0, r1, r5
    movs	r1, #2
    strb	r1, [r0, #0]
    ldrb	r0, [r3, #0]
    sub	r0, #1
    strb	r0, [r3, #0]
.L_skip_2:
    ldr	r0, =0x000007C7
    add	r4, r4, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #31
    lsr	r0, r1, #31
    add	r1, r0, #0
    movs	r2, #4
    bl	F_0806CB30
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r2, =0x000007C7
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldrb	r0, [r4, #0]
    sub	r0, #1
    strb	r0, [r4, #0]
    movs	r0, #126
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    ldrb	r0, [r5, #9]
    mov	r8, r0
    movs	r7, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    ldr	r1, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    sub	r0, #124
    add	r4, r1, #0
    cmp	r0, #4
    bhi	.L_skip_7
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case_5:
    movs	r6, #15
    ldrb	r3, [r5, #8]
    and	r6, r3
    cmp	r6, #1
    bne	.L_skip_7
    ldrb	r1, [r5, #9]
    add	r0, r5, #0
    bl	F_0802AC1C
    cmp	r0, #0
    beq	.L_skip_7
    mov	r0, r8
    add	r1, r7, #0
    bl	F_0800E874
    ldr	r4, =EffectContext
    movs	r1, #146
    lsl	r1, r1, #4
    add	r4, r4, r1
    strh	r0, [r4, #0]
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    add	r7, r0, #0
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =0x000013FE
    ldrh	r2, [r4, #0]
    bl	F_0805AEB0
    cmp	r0, #0
    beq	.L_skip_7
    cmp	r7, r0
    blt	.L_skip_7
    ldrb	r5, [r5, #0]
    and	r6, r5
    cmp	r6, #0
    bne	.L_skip_7
    movs	r0, #127
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =str_will_you_special_summon_a_fusion_materia
    bl	AskYesOrNoQuestion
    movs	r0, #126
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =PromptState
    ldr	r1, =0x00000816
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_7
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    ldr	r1, =0x000013FE
    movs	r3, #146
    lsl	r3, r3, #4
    add	r2, r4, r3
    ldrh	r2, [r2, #0]
    bl	F_0805AEB0
    ldr	r2, =0x000007C7
    add	r1, r4, r2
    strb	r0, [r1, #0]
.L_case:
    movs	r0, #125
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r3, =0x000007C7
    add	r1, r4, r3
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_7
    sub	r0, #1
    strb	r0, [r1, #0]
    movs	r0, #124
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #0
.L_return_2:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
