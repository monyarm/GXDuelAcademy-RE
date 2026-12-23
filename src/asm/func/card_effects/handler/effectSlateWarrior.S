.file "effectSlateWarrior.S"
.thumb
EffectSlateWarrior:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldrb	r1, [r5, #1]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #3
    beq	.L_skip
    cmp	r0, #4
    beq	.L_skip_2
    b	.L_skip_3
.L_skip:
    movs	r0, #8
    ldrb	r2, [r5, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r4, =Duelist
    ldrh	r0, [r5, #0]
    lsl	r6, r0, #23
    lsr	r1, r6, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip_3
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x0000803B
.L_skip_4:
    lsr	r1, r6, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	QueueActionParams
    add	r0, r4, #0
    ldrb	r2, [r5, #0]
    and	r0, r2
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =0x00008001
.L_skip_5:
    ldrh	r5, [r5, #0]
    lsl	r1, r5, #23
    lsr	r1, r1, #24
    b	.L_skip_6
    .ltorg
.L_skip_2:
    ldr	r4, =Duelist
    ldrb	r6, [r5, #4]
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip_3
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r2, r6, #0
    movs	r3, #10
    bl	QueueLinkCardOrZone
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, =0x00008001
.L_skip_7:
    ldrb	r1, [r5, #4]
.L_skip_6:
    add	r0, r2, #0
    bl	QueueActionParam
.L_skip_3:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
