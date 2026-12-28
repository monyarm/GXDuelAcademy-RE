.file "runActionQueue.S"
.thumb
RunActionQueue:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_action_queue_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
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
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_4
.L_skip_3:
    ldr	r4, =ActionQueue
    ldr	r2, =ActionQueue_count
    add	r5, r4, r2
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_4
.L_skip_7:
    add	r7, r4, #0
    add	r7, #12
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    bl	LoadDataInWordChuncks
    ldr	r0, =ActionQueue_lengths
    add	r1, r4, r0
    ldrb	r0, [r1, #0]
    strb	r0, [r4, #8]
    ldrb	r0, [r5, #0]
    sub	r0, #1
    strb	r0, [r5, #0]
    movs	r6, #0
    cmp	r6, r0
    bge	.L_skip_8
    mov	r8, r5
    add	r5, r1, #0
    add	r4, r7, #0
.L_loop:
    lsl	r1, r6, #3
    add	r0, r7, #0
    add	r0, #8
    add	r1, r1, r0
    add	r0, r4, #0
    movs	r2, #8
    bl	LoadDataInWordChuncks
    ldrb	r0, [r5, #1]
    strb	r0, [r5, #0]
    add	r5, #1
    add	r4, #8
    add	r6, #1
    mov	r1, r8
    ldrb	r1, [r1, #0]
    cmp	r6, r1
    blt	.L_loop
.L_skip_8:
    ldr	r7, =DuelEngine
    movs	r2, #212
    lsl	r2, r2, #2
    add	r4, r7, r2
    movs	r0, #4
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r5, =ActionQueue
    movs	r2, #145
    lsl	r2, r2, #4
    add	r6, r5, r2
    movs	r0, #32
    ldrb	r1, [r6, #0]
    orr	r0, r1
    strb	r0, [r6, #0]
    ldr	r1, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r0, =0x0000F041
    ldrb	r1, [r5, #8]
    lsl	r2, r1, #1
    add	r1, r5, #0
    bl	QueueDuelCommand
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    movs	r1, #128
    lsl	r1, r1, #2
    add	r0, r7, r1
    movs	r1, #0
    strh	r1, [r0, #0]
    ldr	r2, =DuelEngine_wait_frames
    add	r0, r7, r2
    strh	r1, [r0, #0]
.L_skip_9:
    ldr	r0, =ActionQueue_step
    add	r1, r5, r0
    movs	r0, #128
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =ActionQueue_unused_90F_5
    add	r1, r5, r0
    movs	r0, #31
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #0]
    and	r0, r1
    strb	r0, [r6, #0]
    ldr	r0, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_action_queue_step
    add	r0, r0, r2
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
.L_skip:
    bl	RunAction
    ldr	r0, =ActionQueue
    movs	r1, #145
    lsl	r1, r1, #4
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip_10
    ldr	r0, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_action_queue_step
    add	r0, r0, r2
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
.L_skip_6:
    ldr	r0, =DuelEngine
    movs	r2, #212
    lsl	r2, r2, #2
    add	r1, r0, r2
    ldrb	r2, [r1, #0]
    lsl	r1, r2, #30
    add	r4, r0, #0
    cmp	r1, #0
    blt	.L_skip_4
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    lsl	r0, r2, #29
    lsr	r3, r0, #31
    cmp	r3, #0
    bne	.L_skip_11
    ldr	r1, =DuelEngine_wait_frames
    add	r2, r4, r1
    ldrh	r0, [r2, #0]
    add	r0, #1
    strh	r0, [r2, #0]
    lsl	r0, r0, #16
    ldr	r1, =0x03BF0000
    cmp	r0, r1
    bls	.L_skip_10
    strh	r3, [r2, #0]
    movs	r0, #231
    lsl	r0, r0, #8
    bl	QueueDuelCommandNoArgs
    bl	FadeOutMusic
    ldr	r1, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_4
    .ltorg
.L_skip_11:
    ldr	r1, =DuelEngine_wait_frames
    add	r0, r4, r1
    movs	r1, #0
    strh	r1, [r0, #0]
    ldr	r0, =ActionQueue
    ldr	r1, =0x00000FFF
    ldrh	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #30
    beq	.L_skip_12
    cmp	r1, #30
    blt	.L_skip_13
    cmp	r1, #43
    bgt	.L_skip_13
    cmp	r1, #41
    blt	.L_skip_13
.L_skip_12:
    bl	PlayDuelMusic
.L_skip_13:
    ldr	r0, =ActionQueue
    ldr	r2, =ActionQueue_count
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_action_queue_step
    add	r0, r0, r1
    movs	r1, #0
    strb	r1, [r0, #0]
.L_skip_10:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
