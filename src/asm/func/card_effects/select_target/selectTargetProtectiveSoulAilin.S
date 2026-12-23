.file "selectTargetProtectiveSoulAilin.S"
.thumb
SelectTargetProtectiveSoulAilin:
    push	{r4, r5, lr}
    add	r5, r0, #0
    movs	r0, #30
    ldrb	r2, [r5, #1]
    and	r0, r2
    cmp	r0, #12
    bne	.L_skip_5
    ldr	r0, =EffectContext
    movs	r3, #248
    lsl	r3, r3, #3
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_6
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldrh	r2, [r5, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    neg	r1, r0
    orr	r1, r0
    lsr	r4, r1, #31
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    bl	F_080618F8
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #2
    orr	r4, r0
.L_skip_7:
    cmp	r4, #0
    beq	.L_skip_8
    cmp	r4, #0
    blt	.L_skip_9
    cmp	r4, #2
    bgt	.L_skip_9
    sub	r1, r4, #1
    b	.L_skip_10
    .ltorg
.L_skip_8:
    ldr	r0, =table_17D621C + 0x164
    ldr	r1, =0x0000080D
    ldr	r2, =table_17D621C + 0x188
    movs	r3, #1
    bl	AgbAssert
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_9:
    ldr	r0, =str_select_effect_to_activate
    .ifdef REGION_JP
    ldr	r3, =0x00000E46
    .else
    ldr	r3, =0x00000E9A
    .endif
    add	r1, r0, r3
    .ifdef REGION_JP
    add	r3, #38
    .else
    add	r3, #34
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
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, [pc, #16]
    ldr	r1, =0x00000816
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
.L_skip_10:
    add	r0, r5, #0
    bl	AddEffectTarget
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000
    ldrb	r0, [r2, #3]
    lsl	r2, r0, #8
    .ltorg
.L_skip_5:
    add	r0, r5, #0
    bl	SelectTargetEquip
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
