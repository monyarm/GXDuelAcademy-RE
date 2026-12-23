.file "selectTargetCopycat.S"
.thumb
SelectTargetCopycat:
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldrb	r1, [r4, #0]
    movs	r2, #1
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    sub	r2, #2
    add	r0, r4, #0
    movs	r1, #1
    bl	F_08072D44
    add	r1, r0, #0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #8]
    and	r0, r2
    strb	r0, [r4, #8]
    cmp	r1, #255
    beq	.L_skip_2
    add	r0, r4, #0
    bl	SelectEffectTarget
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    movs	r3, #248
    lsl	r3, r3, #3
    add	r5, r0, r3
    ldr	r0, [r5, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #8]
    and	r0, r3
    strb	r0, [r4, #8]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r2, r0
    bl	CountMonsters
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =str_select_opponents_monster_to_switch_atk
    bl	AskQuestion
    ldr	r2, [r5, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r0, #224
    lsl	r0, r0, #16
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_5
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_5:
    movs	r0, #3
    bl	PlaySfx
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r6, r0, r1
    ldr	r2, [r6, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip_6
    cmp	r0, #1
    bgt	.L_skip_7
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_skip_9
    .ltorg
.L_skip_7:
    cmp	r0, #2
    beq	.L_skip_10
    b	.L_skip_9
.L_skip_8:
    ldr	r0, =str_select_monster_to_equip
    bl	AskQuestion
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    b	.L_skip_11
    .ltorg
.L_skip_6:
    ldr	r1, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r1, r3
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r6, #0]
.L_loop:
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_12:
.ifdef REGION_JP
    ldr	r0, =0x00E000E0
.else
    ldr	r0, [pc, #64]
.endif
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r1, r4, #0
    add	r0, r5, #0
    bl	CanTargetEquip
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_13
    add	r0, r5, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_loop
    ldr	r2, [r6, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_loop
.ifndef REGION_JP
    lsl	r0, r4, #3
    lsl	r0, r4, #3
.endif
    .ltorg
.L_skip_13:
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop
.L_skip_10:
    ldr	r0, =str_which_points_will_you_increase_by_700
.ifdef REGION_JP
    ldr	r2, =0x00001D78
    add	r1, r0, r2
    ldr	r3, =0x00001D88
.else
    ldr	r2, =0x00001CF6
    add	r1, r0, r2
    movs	r3, #232
    lsl	r3, r3, #5
.endif
    add	r2, r0, r3
    movs	r3, #0
    bl	AskMultiple
.L_skip_11:
    ldr	r2, [r6, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_loop
    .ltorg
.L_skip_9:
.ifdef REGION_JP
    ldr	r0, =PromptState
.else
    ldr	r0, [pc, #20]
.endif
    ldr	r1, =0x00000816
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r1, #1
    add	r0, r5, #0
    bl	AddEffectTarget
    movs	r0, #1
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
.ifndef REGION_JP
    ldrb	r0, [r2, #3]
    lsl	r2, r0, #8
.endif
    .ltorg
