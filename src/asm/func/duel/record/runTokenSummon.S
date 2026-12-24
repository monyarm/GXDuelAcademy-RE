.file "runTokenSummon.S"
.thumb
RunTokenSummon:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =MonsterRecord
    add	r6, r5, #0
    add	r6, #94
    ldrh	r1, [r6, #0]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip
    ldrb	r3, [r5, #3]
    lsl	r0, r3, #31
    movs	r7, #33
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r7, =0x00008021
.L_skip_2:
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #8
    ldrb	r0, [r5, #2]
    orr	r1, r0
    ldrh	r0, [r5, #4]
    lsr	r2, r0, #1
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    movs	r4, #1
    and	r2, r4
    lsl	r2, r2, #15
    lsr	r0, r3, #1
    movs	r3, #63
    and	r0, r3
    lsl	r0, r0, #4
    orr	r2, r0
    movs	r0, #8
    orr	r2, r0
    ldrb	r3, [r5, #5]
    lsl	r0, r3, #29
    lsr	r0, r0, #31
    and	r0, r4
    lsl	r0, r0, #2
    orr	r2, r0
    add	r0, r7, #0
    bl	QueueActionParams
    ldrb	r1, [r5, #3]
    lsl	r0, r1, #31
    movs	r2, #3
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x00008003
.L_skip_3:
    ldrb	r1, [r5, #2]
    add	r0, r2, #0
    bl	QueueActionParam
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrb	r3, [r5, #3]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldrb	r2, [r5, #2]
    movs	r1, #8
    bl	TriggerCardEffectEvent
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
