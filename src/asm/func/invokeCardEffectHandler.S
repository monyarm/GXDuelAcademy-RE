.file "invokeCardEffectHandler.S"
.thumb
InvokeCardEffectHandler:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =UnkRam_02020630
    ldr	r1, =0x000005DF
    add	r6, r0, r1
    ldrb	r2, [r6, #0]
    add	r5, r0, #0
    cmp	r2, #0
    beq	.L_skip
    cmp	r2, #1
    beq	.L_skip_2
.L_loop:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    ldr	r3, =Duelist
    ldr	r2, =0x000005A4
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	FindCardEffect
    ldr	r4, =EffectContext
    movs	r3, #250
    lsl	r3, r3, #3
    add	r1, r4, r3
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    cmp	r0, #0
    blt	.L_loop
    ldr	r0, =EffectContext_handler
    add	r3, r4, r0
    ldr	r2, =card_effect_table
    movs	r0, #0
    ldrsh	r1, [r1, r0]
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r2, #4
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r3, #0]
    cmp	r0, #0
    beq	.L_loop
    ldr	r1, =EffectContext_handler_step
    add	r0, r4, r1
    strb	r7, [r0, #0]
    ldr	r2, =EffectContext_unk_7C7
    add	r1, r4, r2
    movs	r0, #0
    strb	r0, [r1, #0]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
.L_skip_2:
    movs	r3, #188
    lsl	r3, r3, #3
    add	r1, r5, r3
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r4, =EffectContext
    ldr	r0, =EffectContext_handler
    add	r2, r4, r0
    ldr	r1, =0x000005A4
    add	r0, r5, r1
    sub	r3, #36
    add	r1, r5, r3
    ldr	r2, [r2, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r4, =EffectContext
    ldr	r2, =EffectContext_handler
    add	r1, r4, r2
    ldr	r3, =0x000005A4
    add	r0, r5, r3
    ldr	r2, [r1, #0]
    movs	r1, #0
.L_skip_4:
    bl	CallFunctionBxR2
    ldr	r1, =EffectContext_handler_step
    add	r4, r4, r1
    strb	r0, [r4, #0]
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_5
    ldr	r0, =UnkRam_02020630
    ldr	r3, =0x000005DF
    add	r0, r0, r3
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
