.file "effectLimiterRemoval.S"
.thumb
EffectLimiterRemoval:
@ name: low confidence, shared by #5838; Limiter Removal
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r6, #0
    ldr	r7, =TargetSelect
.L_loop:
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r6, r0
    add	r0, r0, r7
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_2
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r2, r4, #0
    movs	r3, #4
    bl	F_0801A5BC
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #3
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x00008003
.L_skip_3:
    add	r1, r4, #0
    add	r0, r2, #0
    bl	QueueActionParam
.L_skip_2:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    movs	r0, #0
    bx	lr
