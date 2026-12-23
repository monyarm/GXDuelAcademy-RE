.file "selectTargetCorpseOfYataGarasu.S"
.thumb
SelectTargetCorpseOfYataGarasu:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #8]
    and	r0, r2
    strb	r0, [r4, #8]
    movs	r7, #0
    movs	r5, #0
    ldr	r6, =Duelist
.L_loop:
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =TargetSelect - Duelist
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_3
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r6
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_3
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    bl	IsSpiritMonster
    cmp	r0, #0
    beq	.L_skip_3
    movs	r7, #1
.L_skip_3:
    add	r5, #1
    cmp	r7, #0
    bne	.L_skip_4
    cmp	r5, #4
    ble	.L_loop
    add	r0, r4, #0
    movs	r1, #0
    b	.L_skip_5
    .ltorg
.L_skip_4:
    movs	r0, #1
    ldrb	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_6
    add	r0, r4, #0
    movs	r1, #1
    b	.L_skip_5
.L_skip_6:
    ldr	r0, =str_select_effect_to_activate
.ifdef REGION_JP
    ldr	r2, =0x00000DF2
    add	r1, r0, r2
    ldr	r3, =0x00000E1C
.else
    movs	r2, #230
    lsl	r2, r2, #4
    add	r1, r0, r2
    ldr	r3, =0x00000E7C
.endif
    add	r2, r0, r3
    movs	r3, #0
    bl	AskMultiple
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
.ifdef REGION_JP
    ldr	r0, =PromptState
.else
    ldr	r0, [pc, #20]
.endif
    ldr	r1, =0x00000816
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r0, r4, #0
.L_skip_5:
    bl	AddEffectTarget
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.ifndef REGION_JP
    .hword 0x0000
    ldrb	r0, [r2, #3]
    lsl	r2, r0, #8
.endif
    .ltorg
