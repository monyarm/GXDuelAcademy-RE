.file "effectSandGambler.S"
.thumb
EffectSandGambler:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    bl	F_08018850
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #22
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r6, =Duelist
    ldr	r1, =UnkRam_020278A6 - Duelist
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_3
    cmp	r0, #7
    bne	.L_skip
    bl	CleanupCardActions
    movs	r4, #0
    movs	r7, #1
    ldr	r0, =TargetSelect - Duelist
    add	r6, r6, r0
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r2, r1, #31
    lsr	r0, r2, #31
    sub	r0, r7, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_4
    lsr	r0, r2, #31
    add	r1, r7, #0
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_4:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    bl	ProcessCardActions
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r1, =0x00005610
    add	r6, r6, r1
.L_loop_2:
    ldrb	r0, [r5, #0]
    lsl	r2, r0, #31
    lsr	r1, r2, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_5
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_5:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_2
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
