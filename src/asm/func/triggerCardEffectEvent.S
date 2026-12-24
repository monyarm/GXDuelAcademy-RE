.file "triggerCardEffectEvent.S"
.thumb
TriggerCardEffectEvent:
    push	{r4, r5, r6, lr}
    sub	sp, #32
    add	r4, r0, #0
    add	r5, r2, #0
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    ldr	r3, =EffectContext
    ldr	r1, =0x000007BF
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #2
    movs	r0, #248
    lsl	r0, r0, #3
    add	r1, r3, r0
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #6
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, =EffectContext_unk_7BC_0
    add	r0, r3, r1
    ldr	r1, [r0, #0]
    movs	r0, #255
    lsl	r0, r0, #10
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    lsl	r0, r1, #14
    lsr	r0, r0, #24
    cmp	r0, #199
    bls	.L_skip_2
.L_skip_3:
    movs	r0, #1
    bl	F_08059434
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    add	r1, sp, #24
    strh	r4, [r1, #0]
    strh	r6, [r1, #2]
    strh	r5, [r1, #4]
    lsr	r0, r5, #16
    strh	r0, [r1, #6]
    ldr	r3, =DuelEngine
    ldr	r2, =0x00000351
    add	r0, r3, r2
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #28
    cmp	r0, #0
    blt	.L_skip_2
    lsl	r0, r2, #30
    cmp	r0, #0
    blt	.L_skip_2
    movs	r2, #212
    lsl	r2, r2, #2
    add	r0, r3, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    cmp	r0, #0
    blt	.L_skip_2
    ldr	r0, =0x0000F059
    movs	r2, #10
    bl	QueueDuelCommand
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    mov	r0, sp
    movs	r1, #24
    bl	FastClearMemory
    mov	r1, sp
    movs	r0, #1
    and	r4, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    orr	r0, r4
    strb	r0, [r1, #0]
    movs	r1, #63
    and	r1, r6
    lsl	r1, r1, #13
    ldr	r0, [sp, #0]
    ldr	r2, =0xFFF81FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [sp, #0]
    mov	r1, sp
    movs	r2, #255
    lsl	r2, r2, #1
    add	r0, r2, #0
    ldrh	r2, [r1, #0]
    orr	r0, r2
    strh	r0, [r1, #0]
    mov	r2, sp
    ldrb	r1, [r2, #1]
    movs	r0, #31
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #1]
    mov	r0, sp
    strh	r5, [r0, #4]
    mov	r1, sp
    lsr	r0, r5, #16
    strh	r0, [r1, #6]
    mov	r0, sp
    movs	r1, #0
    bl	SetPendingCardEffectArgs
    ldr	r2, =EffectContext
    ldr	r0, =EffectContext_unk_7BC_0
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~EffectContext_respond_step_MASK
    and	r0, r1
    movs	r1, #200
    lsl	r1, r1, #10
    orr	r0, r1
    str	r0, [r2, #0]
.L_skip_2:
    add	sp, #32
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
