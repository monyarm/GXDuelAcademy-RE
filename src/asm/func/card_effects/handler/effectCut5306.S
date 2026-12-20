.file "effectCut5306.S"
.thumb
EffectCut5306:
@ used only by cut card 5306 (Skull Knight #2); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =0x000014BA
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    ble	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r4, [r4, #0]
    lsl	r4, r4, #31
    lsr	r4, r4, #31
    movs	r0, #0
    bl	F_0800B86C
    add	r1, r0, #0
    add	r0, r4, #0
    movs	r2, #1
    movs	r3, #4
    bl	RecordMonsterSet
.L_skip_2:
    movs	r0, #10
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
    ldrb	r4, [r4, #0]
    and	r0, r4
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =0x00008024
.L_skip_3:
    add	r0, r1, #0
    bl	QueueAction
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
