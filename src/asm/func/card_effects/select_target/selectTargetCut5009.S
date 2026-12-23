.file "selectTargetCut5009.S"
.thumb
SelectTargetCut5009:
@ used only by cut card 5009 (Riryoku); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r5, r0, r1
    ldr	r2, [r5, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    add	r0, r4, #0
    movs	r1, #0
    bl	ConditionCut5009
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =str_select_monster_to_halve_its_atk
    b	.L_skip_7
    .ltorg
.L_skip:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r0, =0x00E000E0
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r4, #0
    bl	SelectEffectTarget
    b	.L_skip_10
    .ltorg
.L_skip_5:
    ldr	r0, =str_select_monster_to_increase_atk
.L_skip_7:
    bl	AskQuestion
.L_skip_10:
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
.L_skip_9:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_6:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
.L_skip_8:
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r5, #0]
    b	.L_skip_9
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_11:
    ldr	r0, [pc, #28]
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    ldrb	r0, [r4, #9]
    cmp	r0, r1
    bne	.L_skip_12
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_9
    lsl	r0, r4, #3
    lsl	r0, r4, #3
    .ltorg
.L_skip_12:
    add	r0, r4, #0
    bl	SelectEffectTarget
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
