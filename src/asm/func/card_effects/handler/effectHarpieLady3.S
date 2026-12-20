.file "effectHarpieLady3.S"
.thumb
EffectHarpieLady3:
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    ldrh	r1, [r4, #4]
    lsr	r0, r0, #24
    cmp	r1, r0
    beq	.L_skip
    movs	r5, #1
    add	r0, r5, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x00008001
.L_skip_2:
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	QueueActionParam
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #82
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x00008052
.L_skip_3:
    ldrb	r1, [r4, #4]
    add	r0, r2, #0
    movs	r2, #5
    bl	DrawDialogueNumber
.L_skip:
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #23
    ldrh	r1, [r4, #6]
    lsr	r0, r0, #24
    cmp	r1, r0
    beq	.L_skip_4
    movs	r5, #1
    add	r0, r5, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =0x00008001
.L_skip_5:
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	QueueActionParam
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #82
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r2, =0x00008052
.L_skip_6:
    ldrb	r1, [r4, #6]
    add	r0, r2, #0
    movs	r2, #5
    bl	DrawDialogueNumber
.L_skip_4:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
