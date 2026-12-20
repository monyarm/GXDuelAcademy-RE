.file "effectFairyBox.S"
.thumb
EffectFairyBox:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    ldrb	r2, [r4, #4]
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    cmp	r2, #255
    beq	.L_skip
    ldr	r6, =Duelist
    movs	r3, #127
    add	r0, r2, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r5, #128
    and	r2, r5
    lsl	r0, r2, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip
    lsr	r0, r1, #24
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #16
    ldrb	r3, [r4, #0]
    lsl	r2, r3, #31
    lsr	r1, r1, #23
    lsr	r0, r2, #31
    cmp	r1, r0
    beq	.L_skip
    ldr	r0, [r4, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #10
    cmp	r0, r1
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip
    lsr	r0, r2, #31
    movs	r1, #21
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, =UnkRam_020278A6 - Duelist
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #1
    and	r0, r3
    movs	r2, #101
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x00008065
.L_skip_4:
    ldrh	r1, [r4, #4]
    add	r0, r2, #0
    bl	QueueActionParam
.L_skip_3:
    movs	r0, #10
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
