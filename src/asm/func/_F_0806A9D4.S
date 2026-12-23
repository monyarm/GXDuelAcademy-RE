.file "_F_0806A9D4.S"
.thumb
F_0806A9D4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #128
    add	r7, r0, #0
    ldr	r0, =Duelist
    mov	r8, r0
    ldr	r1, =0x00005654
    add	r1, r8
    ldrb	r5, [r1, #0]
    cmp	r5, #1
    beq	.L_skip
    cmp	r5, #1
    bgt	.L_skip_2
    cmp	r5, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r5, #2
    beq	.L_skip_5
    cmp	r5, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    cmp	r7, #0
    beq	.L_skip_7
    bl	Random
    ldr	r1, =PromptState
    movs	r2, #1
    and	r0, r2
    ldr	r2, =PromptState_answer
    add	r1, r1, r2
    strh	r0, [r1, #0]
    b	.L_skip_8
    .ltorg
.L_skip_7:
    ldr	r0, =str_select_heads_or_tails
.ifdef REGION_JP
    ldr	r3, =0x00002A22
.else
    ldr	r3, =0x0000289C
.endif
    add	r1, r0, r3
.ifdef REGION_JP
    add	r3, #8
.else
    add	r3, #6
.endif
    add	r2, r0, r3
    movs	r3, #0
    bl	AskMultiple
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	Random
    add	r4, r0, #0
    movs	r1, #1
    and	r4, r1
    ldr	r0, =PromptState
    ldr	r2, =PromptState_answer
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    sub	r1, r1, r0
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    movs	r0, #9
    cmp	r7, #0
    beq	.L_skip_9
    ldr	r0, =0x00008009
.L_skip_9:
    add	r1, r4, #0
    add	r2, r6, #0
    bl	QueueActionParams
    cmp	r4, r6
    bne	.L_skip_10
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unk_46
    add	r0, r8
    strh	r5, [r0, #0]
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_46
    add	r1, r8
    movs	r0, #0
    strh	r0, [r1, #0]
.L_skip_11:
    ldr	r0, =Duelist
    ldr	r3, =0x00005654
    add	r0, r0, r3
    b	.L_skip_12
    .ltorg
.L_skip_5:
    add	r0, r7, #0
    bl	F_0806A9D0
    cmp	r0, #4
    ble	.L_skip_4
    cmp	r7, #0
    beq	.L_skip_13
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unk_46
    add	r0, r8
    ldrh	r0, [r0, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, =str_redo_coin_toss
    bl	AskYesOrNoQuestion
.L_skip_8:
    ldr	r0, =Duelist
    ldr	r1, =0x00005654
    add	r0, r0, r1
.L_skip_12:
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    movs	r0, #0
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_answer
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #0
    strb	r0, [r1, #0]
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_skip_14:
    add	sp, #128
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
