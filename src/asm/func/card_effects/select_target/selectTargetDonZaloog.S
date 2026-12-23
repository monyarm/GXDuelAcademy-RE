.file "selectTargetDonZaloog.S"
.thumb
SelectTargetDonZaloog:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    add	r7, r1, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #13
    bls	.L_skip
    b	.L_case_5
.L_skip:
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
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
.L_case:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r6, #8]
    and	r0, r2
    strb	r0, [r6, #8]
    movs	r0, #1
    ldrb	r3, [r6, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_case_5
.L_skip_2:
    movs	r5, #0
    movs	r4, #0
.L_loop:
    add	r0, r6, #0
    add	r1, r7, #0
    add	r2, r4, #0
    bl	F_08034E9C
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #1
    lsl	r0, r4
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_3:
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop
    cmp	r5, #1
    beq	.L_skip_4
    cmp	r5, #1
    bgt	.L_skip_5
    b	.L_case_5
.L_skip_5:
    cmp	r5, #2
    beq	.L_skip_6
    cmp	r5, #3
    beq	.L_skip_7
    b	.L_case_5
.L_skip_4:
    ldr	r0, =str_select_effect_to_activate
.ifdef REGION_JP
    ldr	r4, =0x00000A2A
    add	r1, r0, r4
    ldr	r3, =0x00000AF6
.else
    ldr	r4, =0x00000A2E
    add	r1, r0, r4
    ldr	r3, =0x00000B28
.endif
    add	r2, r0, r3
    movs	r3, #0
    bl	AskMultiple
    ldr	r2, =EffectContext
    movs	r4, #248
    lsl	r4, r4, #3
    add	r2, r2, r4
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #3
    b	.L_skip_8
    .ltorg
.L_skip_6:
.ifdef REGION_JP
    ldr	r0, =str_select_effect_to_activate
    ldr	r2, =0x00000A56
    add	r1, r0, r2
    ldr	r3, =0x00000AF6
.else
    ldr	r0, [pc, #32]
    ldr	r2, =0x00000A6A
    add	r1, r0, r2
    ldr	r3, =0x00000B28
.endif
    add	r2, r0, r3
    movs	r3, #0
    bl	AskMultiple
    ldr	r2, =EffectContext
    movs	r4, #248
    lsl	r4, r4, #3
    add	r2, r2, r4
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    b	.L_skip_8
.ifndef REGION_JP
    add	r7, pc, #952
    lsr	r6, r0, #5
.endif
    .ltorg
.L_skip_7:
.ifdef REGION_JP
    ldr	r0, =str_select_effect_to_activate
    ldr	r2, =0x00000A2A
    add	r1, r0, r2
    ldr	r3, =0x00000A56
    add	r2, r0, r3
    ldr	r4, =0x00000AF6
.else
    ldr	r0, [pc, #36]
    ldr	r2, =0x00000A2E
    add	r1, r0, r2
    ldr	r3, =0x00000A6A
    add	r2, r0, r3
    ldr	r4, =0x00000B28
.endif
    add	r3, r0, r4
    bl	AskMultiple
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #4
    b	.L_skip_8
.ifndef REGION_JP
    .hword 0x0000
    add	r7, pc, #952
    lsr	r6, r0, #5
.endif
    .ltorg
.L_case_2:
.ifdef REGION_JP
    ldr	r0, =PromptState
.else
    .hword 0x4804
.endif
    ldr	r1, =0x00000816
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_9
    cmp	r0, #1
    beq	.L_skip_10
    b	.L_skip_11
.ifndef REGION_JP
    .hword 0x0000
    ldrb	r0, [r2, #3]
    lsl	r2, r0, #8
.endif
    .ltorg
.L_skip_9:
    add	r0, r6, #0
    movs	r1, #0
    b	.L_skip_12
.L_skip_10:
    add	r0, r6, #0
    movs	r1, #2
    bl	AddEffectTarget
    b	.L_skip_11
.L_case_3:
    ldr	r0, =PromptState
    ldr	r4, =PromptState_answer
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_13
    cmp	r0, #1
    beq	.L_skip_14
    b	.L_skip_15
    .ltorg
.L_skip_13:
    add	r0, r6, #0
    movs	r1, #1
    bl	AddEffectTarget
    b	.L_skip_15
.L_skip_14:
    add	r0, r6, #0
    movs	r1, #2
    bl	AddEffectTarget
.L_skip_15:
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    b	.L_skip_16
    .ltorg
.L_case_4:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r0, r6, #0
.L_skip_12:
    bl	AddEffectTarget
.L_skip_11:
    ldr	r2, =EffectContext
    movs	r3, #248
    lsl	r3, r3, #3
    add	r2, r2, r3
.L_skip_16:
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #5
.L_skip_8:
    orr	r0, r1
    str	r0, [r2, #0]
.L_loop_2:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_case_6:
.ifdef REGION_JP
    ldr	r0, =0x000E000E
.else
    .hword 0x4808
.endif
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop_2
    ldr	r0, =Duelist
    ldr	r4, =0x00005668
    add	r0, r0, r4
    ldrb	r1, [r0, #0]
    add	r0, r6, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_17
.L_loop_3:
    movs	r0, #1
    bl	PlaySfx
    b	.L_case_5
.ifndef REGION_JP
    lsl	r6, r1, #0
    lsl	r6, r1, #0
.endif
    .ltorg
.L_skip_17:
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop_2
.L_case_7:
    ldr	r0, =0x00FE00FE
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop_2
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r6, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    bne	.L_loop_3
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop_2
    .ltorg
.L_case_8:
    movs	r0, #240
    lsl	r0, r0, #16
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop_2
    ldr	r0, =Duelist
    ldr	r2, =0x00005668
    add	r0, r0, r2
    ldrb	r1, [r0, #0]
    add	r0, r6, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    bne	.L_loop_3
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop_2
    .ltorg
.L_case_5:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
