.file "_F_0807A3F0.S"
.thumb
F_0807A3F0:
    push	{r4, lr}
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r2, [r1, #1]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	F_08022868
    cmp	r0, #0
    bne	.L_skip
    bl	RefreshCardStatsWhenDue
    cmp	r0, #0
    beq	.L_skip
    bl	RunMessageOverDuel
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    bl	ProcessTargetSelectRequest
    cmp	r0, #0
    bne	.L_skip
    bl	RunMonsterRecord
    cmp	r0, #0
    bne	.L_skip
    bl	RunPendingEffects
    cmp	r0, #0
    bne	.L_skip
    ldr	r4, =UnkRam_0200A220
    ldrb	r0, [r4, #6]
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_3:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip
.L_skip_4:
    movs	r0, #28
    movs	r1, #0
    bl	QueueActionParam
    b	.L_skip_6
.L_skip_2:
    bl	F_0807A93C
    cmp	r0, #0
    bne	.L_skip
.L_skip_6:
    ldrb	r0, [r4, #6]
    add	r0, #1
    strb	r0, [r4, #6]
    b	.L_skip
.L_skip_5:
    ldrb	r0, [r4, #7]
    add	r0, #1
    strb	r0, [r4, #7]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #59
    bls	.L_skip
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
