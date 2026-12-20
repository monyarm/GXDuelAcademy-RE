.file "_F_0806BB08.S"
.thumb
F_0806BB08:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    add	r6, r2, #0
    ldr	r0, =Duelist
    mov	r8, r0
    ldr	r0, =DUELIST_SIZE
    add	r1, r5, #0
    mul	r1, r0
    mov	r9, r1
    mov	r4, r9
    add	r4, r8
    ldrb	r2, [r4, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    mov	sl, r0
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =0x00005654
    add	r2, r8
    ldrb	r3, [r2, #0]
    cmp	r3, #0
    bne	.L_skip_2
    ldr	r0, =EffectContext
    ldr	r4, =EffectContext_unk_804
    add	r1, r0, r4
    strb	r3, [r1, #0]
    ldr	r1, =EffectContext_unk_805
    add	r0, r0, r1
    strb	r6, [r0, #0]
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r1, =EffectContext
    ldr	r2, =EffectContext_unk_805
    add	r7, r1, r2
    ldrb	r0, [r7, #0]
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =EffectContext_unk_804
    add	r6, r1, r0
    ldrb	r0, [r6, #0]
    cmp	r0, #9
    bhi	.L_skip_3
    add	r0, #1
    strb	r0, [r6, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    bl	Random
    ldrb	r1, [r4, #27]
    lsr	r2, r1, #7
    mov	r1, sl
    ldrb	r4, [r4, #28]
    and	r1, r4
    lsl	r1, r1, #1
    orr	r1, r2
    bl	__modsi3
    movs	r2, #1
    cmp	r5, #0
    beq	.L_skip_4
    ldr	r2, =0x00008001
.L_skip_4:
    mov	r1, r9
    add	r4, r0, r1
    ldr	r0, =Duelist_hand
    add	r0, r8
    add	r4, r4, r0
    ldrb	r1, [r4, #0]
    add	r0, r2, #0
    bl	QueueActionParam
    ldrb	r1, [r4, #0]
    add	r0, r5, #0
    movs	r2, #0
    bl	F_08018544
    ldrb	r0, [r7, #0]
    sub	r0, #1
    movs	r1, #0
    strb	r0, [r7, #0]
    strb	r1, [r6, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
