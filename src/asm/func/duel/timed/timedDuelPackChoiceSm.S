.file "timedDuelPackChoiceSm.S"
.thumb
TimedDuelPackChoiceSm:
    push	{r4, r5, lr}
    ldr	r4, =TimedDuelScreen
    ldrb	r0, [r4, #11]
    lsr	r1, r0, #6
    movs	r5, #3
    add	r0, r5, #0
    ldrb	r2, [r4, #12]
    and	r0, r2
    lsl	r0, r0, #2
    orr	r0, r1
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_4
    b	.L_return
.L_skip_3:
    bl	FadeOutTimedDuelList
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_return
.L_skip_5:
    ldrb	r1, [r4, #10]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldrh	r2, [r4, #10]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    add	r1, r1, r0
    movs	r0, #3
    bl	StartDuel
    ldrb	r3, [r4, #11]
    lsr	r0, r3, #6
    add	r1, r5, #0
    ldrb	r2, [r4, #12]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r5
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r3
    orr	r0, r2
    strb	r0, [r4, #11]
    lsr	r1, r1, #2
    and	r1, r5
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r4, #12]
    and	r0, r2
    b	.L_skip_6
.L_skip:
    ldr	r0, =SysState
    movs	r1, #129
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_return
    ldr	r0, =SaveData
    ldr	r2, =WeekDay - SaveData
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #6
    beq	.L_skip_7
    cmp	r0, #0
    bne	.L_skip_8
.L_skip_7:
    movs	r0, #0
    bl	PlayMusic
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #1
    bl	PlayMusic
.L_skip_9:
    bl	OpenTimedDuelsInReach
    bl	CountTimedDuelsWon
    bl	LoadTimedDuelSelect
    ldr	r4, =TimedDuelScreen
    ldrb	r1, [r4, #10]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    bl	LoadTimedDuelPlates
    ldrb	r2, [r4, #10]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    bl	LoadChosenTitle
    ldrb	r5, [r4, #11]
    lsr	r0, r5, #6
    movs	r3, #3
    add	r1, r3, #0
    ldrb	r2, [r4, #12]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r3
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r5
    orr	r0, r2
    strb	r0, [r4, #11]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r4, #12]
    and	r0, r2
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    bl	FadeInTimedDuelList
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_return
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #11]
    and	r0, r1
    movs	r1, #63
    and	r0, r1
    strb	r0, [r4, #11]
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r4, #12]
    and	r0, r2
    sub	r1, #124
    and	r0, r1
    movs	r1, #16
.L_skip_6:
    orr	r0, r1
    strb	r0, [r4, #12]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
