.file "effectGilasaurus.S"
.thumb
EffectGilasaurus:
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r2, [r0, #0]
    cmp	r2, #127
    beq	.L_skip_2
    cmp	r2, #127
    bgt	.L_skip_3
    cmp	r2, #126
    beq	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_3:
    cmp	r2, #128
    bne	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r5, #1
    sub	r0, r5, r0
    ldr	r1, =0x0000137D
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    beq	.L_skip
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r5, r0
    bl	CheckPlayerCanActivateEffects
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r5, r0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    sub	r0, r5, r0
    movs	r1, #29
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r5, =Duelist
    ldr	r1, =UnkRam_020278A6 - Duelist
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    ldrb	r0, [r4, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldrh	r4, [r4, #0]
    lsl	r3, r4, #23
    lsr	r1, r3, #24
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r2, r2, #17
    lsr	r2, r2, #17
    movs	r1, #17
    movs	r3, #0
    bl	SetTargetSelectRequest
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_4:
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r1, =Duelist
    ldr	r2, =UnkRam_020278A6 - Duelist
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    movs	r2, #1
    movs	r3, #4
    bl	RecordMonsterSet
    movs	r0, #125
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
