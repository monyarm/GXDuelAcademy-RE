.file "_F_0803F7BC.S"
.thumb
F_0803F7BC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    add	r6, r1, #0
    ldr	r0, =EffectContext
    mov	r8, r0
    ldr	r0, =EffectContext_handler_step
    add	r0, r8
    ldrb	r5, [r0, #0]
    cmp	r5, #128
    bne	.L_skip
    movs	r4, #253
    lsl	r4, r4, #3
    add	r4, r8
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    movs	r1, #255
    lsl	r1, r1, #1
    ldrh	r2, [r6, #0]
    and	r1, r2
    ldr	r0, =0xFFFFFE01
    ldrh	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r3, =Duelist
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r5, r2
    lsr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	FindCardEffect
    movs	r3, #128
    lsl	r3, r3, #4
    add	r3, r8
    ldr	r2, =card_effect_table
    lsl	r1, r0, #3
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r2, #4
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    str	r0, [r3, #0]
    cmp	r0, #0
    beq	.L_skip_2
.L_skip:
    ldr	r4, =EffectContext
    movs	r0, #128
    lsl	r0, r0, #4
    add	r1, r4, r0
    movs	r2, #253
    lsl	r2, r2, #3
    add	r0, r4, r2
    ldr	r2, [r1, #0]
    movs	r1, #0
    bl	CallFunctionBxR2
    ldr	r1, =EffectContext_handler_step
    add	r4, r4, r1
    strb	r0, [r4, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_3
.L_skip_2:
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r1, #80
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =0x00008050
.L_skip_4:
    add	r0, r1, #0
    movs	r1, #1
    movs	r2, #0
    bl	QueueActionParams
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldrb	r0, [r4, #0]
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
