.file "selectTargetBlackLusterSoldierEnvoyOfTheBeginning.S"
.thumb
SelectTargetBlackLusterSoldierEnvoyOfTheBeginning:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r6, r0, r1
    ldr	r0, [r6, #0]
    lsl	r0, r0, #14
    lsr	r4, r0, #24
    cmp	r4, #0
    beq	.L_skip
    cmp	r4, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r0, =str_select_1_monster_on_the_field_to_remove
    bl	AskQuestion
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
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r0, [pc, #52]
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r5, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_5
    ldrb	r0, [r5, #0]
    and	r4, r0
    movs	r0, #59
    cmp	r4, #0
    beq	.L_skip_6
    ldr	r0, =0x0000803B
.L_skip_6:
    ldrh	r5, [r5, #0]
    lsl	r1, r5, #23
    lsr	r1, r1, #24
    movs	r2, #25
    bl	QueueActionParams
    movs	r0, #1
    b	.L_return
    lsl	r0, r6, #3
    lsl	r0, r6, #3
    .ltorg
.L_skip_5:
    movs	r0, #3
    bl	PlaySfx
.L_skip_4:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC03FF
    and	r1, r2
    str	r1, [r0, #0]
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
