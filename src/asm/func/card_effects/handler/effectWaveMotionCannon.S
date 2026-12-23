.file "effectWaveMotionCannon.S"
.thumb
EffectWaveMotionCannon:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, [r5, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    ldrh	r7, [r5, #0]
    cmp	r0, r1
    bne	.L_skip_3
    ldr	r4, =Duelist
    lsl	r6, r7, #23
    lsr	r1, r6, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #24
    movs	r3, #128
    add	r0, r3, #0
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
    lsl	r3, r3, #16
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r4, r4, r2
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #30
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    bne	.L_skip_3
    movs	r0, #28
    and	r0, r4
    cmp	r0, #4
    bne	.L_skip_3
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r3, [r5, #0]
    and	r0, r3
    movs	r2, #64
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x00008040
.L_skip_4:
    lsr	r1, r6, #24
    add	r0, r2, #0
    bl	QueueActionParam
    add	r0, r4, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =0x00008001
.L_skip_5:
    ldrh	r5, [r5, #0]
    lsl	r1, r5, #23
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #30
    ldrb	r2, [r5, #1]
    and	r0, r2
    cmp	r0, #12
    beq	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    ldr	r3, =Duelist
    mov	r9, r3
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    movs	r0, #127
    mov	r8, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mov	sl, r2
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r6, #0
    and	r1, r0
    lsl	r1, r1, #16
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r9
    ldrb	r4, [r0, #0]
    lsl	r0, r4, #30
    lsr	r1, r1, #23
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip_8
    lsr	r1, r3, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_8
    lsl	r0, r4, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_9
    cmp	r0, #4
    bne	.L_skip_2
.L_skip_9:
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r2, =0x00008001
.L_skip_10:
    lsr	r1, r3, #24
    add	r0, r2, #0
    bl	QueueActionParam
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    bl	MoveCardToGraveyard
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r4, r0
    ldrh	r5, [r5, #0]
    lsl	r3, r5, #23
    lsr	r2, r3, #24
    mov	r1, r8
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    add	r1, r6, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r2, r2, r1
    add	r2, r9
    add	r2, #58
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #5
    sub	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r2
    lsl	r1, r1, #3
    bl	InflictDamage
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #1
    ldrb	r5, [r5, #0]
    and	r0, r5
    movs	r2, #66
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r2, =0x00008042
.L_skip_11:
    lsl	r1, r7, #23
.L_skip_6:
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	QueueActionParam
.L_skip_2:
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
