.file "costMultiplicationOfAnts.S"
.thumb
CostMultiplicationOfAnts:
.ifdef REGION_JP
    push	{r4, r5, lr}
    sub	sp, #256
    add	r4, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r5, r0, r1
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_jp
    movs	r0, #1
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_jp_2
    movs	r0, #1
    b	.L_jp_3
    .ltorg
.L_jp_2:
    ldr	r1, =str_select_5_s_7_to_offer
    ldr	r0, =0x00003E56
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =~EffectContext_cost_step_MASK
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    b	.L_jp_4
    .ltorg
.L_jp:
    movs	r0, #224
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_jp_4
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_picked_location
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	CanTargetMultiplicationOfAnts
    cmp	r0, #0
    beq	.L_jp_5
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    add	r1, r5, #0
    bl	TributeCard
    movs	r0, #1
    b	.L_jp_3
    .ltorg
.L_jp_5:
    movs	r0, #3
    bl	PlaySfx
.L_jp_4:
    movs	r0, #0
.L_jp_3:
    add	sp, #256
    pop	{r4, r5}
    pop	{r1}
    bx	r1
.else
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #256
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r0, r1
    ldrh	r3, [r2, #0]
    lsl	r0, r3, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    movs	r6, #0
    ldr	r3, =TargetSelect
    mov	r9, r3
    mov	r8, r2
    ldr	r7, =str_select_5_s_7_to_offer
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r6, r0
    add	r0, r9
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_2
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CanTargetMultiplicationOfAnts
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #1
    ldrb	r3, [r5, #0]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_3
    mov	r0, sp
    add	r1, r7, #0
    ldr	r3, =0x00003D42
    add	r2, r7, r3
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    mov	r0, r8
    ldrh	r2, [r0, #0]
    lsl	r0, r2, #22
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #2
    ldr	r3, =~EffectContext_cost_step_MASK
    add	r1, r3, #0
    and	r2, r1
    orr	r2, r0
    mov	r0, r8
    strh	r2, [r0, #0]
    b	.L_skip_4
    .ltorg
.L_skip_2:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    movs	r0, #1
    b	.L_skip_5
.L_skip:
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_picked_location
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CanTargetMultiplicationOfAnts
    cmp	r0, #0
    beq	.L_skip_6
    add	r0, r5, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    b	.L_skip_7
    .ltorg
.L_skip_3:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
.L_skip_7:
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	TributeCard
    movs	r0, #1
    b	.L_skip_5
.L_skip_6:
    movs	r0, #3
    bl	PlaySfx
.L_skip_4:
    movs	r0, #0
.L_skip_5:
    add	sp, #256
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.endif
