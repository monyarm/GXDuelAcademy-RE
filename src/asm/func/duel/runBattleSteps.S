.file "runBattleSteps.S"
.thumb
RunBattleSteps:
    push	{r4, r5, r6, lr}
    add	r2, r0, #0
    ldr	r6, =battle_steps
    ldr	r4, =BattleState
    ldrb	r1, [r4, #10]
    lsl	r0, r1, #2
    add	r0, r0, r6
    ldr	r1, [r0, #0]
    cmp	r1, #0
    beq	.L_skip
    add	r0, r2, #0
    bl	CallFunctionBxR1
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r0, [r4, #10]
    add	r0, #1
    movs	r5, #0
    strb	r0, [r4, #10]
    strb	r5, [r4, #11]
    strb	r5, [r4, #12]
    strb	r5, [r4, #13]
    bl	HandleWinCondition
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =EffectContext
    movs	r4, #241
    lsl	r4, r4, #3
    add	r3, r2, r4
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r4, [r3, #0]
    and	r0, r4
    strb	r0, [r3, #0]
    ldr	r3, =EffectContext_chain + CardChain_unk_241
    add	r0, r2, r3
    strb	r5, [r0, #0]
    ldr	r4, =EffectContext_chain + CardChain_unk_240_0
    add	r3, r2, r4
    add	r0, r1, #0
    ldrb	r4, [r3, #0]
    and	r0, r4
    strb	r0, [r3, #0]
    ldr	r3, =0x000007CC
    add	r0, r2, r3
    ldrb	r4, [r0, #0]
    and	r1, r4
    strb	r1, [r0, #0]
    ldr	r0, =EffectContext_unk_7BC_0
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~EffectContext_unk_7BC_10_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =UnkRam_02019EE0
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #18
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =Duelist
    ldr	r4, =0x00005634
    add	r3, r2, r4
    ldr	r0, [r3, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r0, =0x00005636
    add	r2, r2, r0
    ldr	r0, =0xFFFF807F
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldrb	r4, [r4, #10]
    lsl	r0, r4, #2
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
.L_skip_2:
    movs	r0, #0
    b	.L_return
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
