.file "runDuelCardList.S"
.thumb
RunDuelCardList:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r6, r1, #0
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    ldr	r4, =DuelFieldState
    ldr	r1, [r4, #0]
    movs	r0, #255
    lsl	r0, r0, #9
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldrh	r0, [r5, #0]
    ldrh	r1, [r6, #0]
    bl	InitEffectDialogue
    ldr	r0, [r4, #0]
    ldr	r1, =~DuelFieldState_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #2
    orr	r0, r1
    str	r0, [r4, #0]
.L_loop:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r2, .L_pool_1
    lsl	r1, r1, #15
    lsr	r0, r1, #24
    lsl	r0, r0, #2
.L_loop_2:
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    lsr	r0, r1, #24
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop
    ldr	r2, [r4, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_step_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r4, #2]
    and	r0, r1
    strh	r0, [r4, #2]
    b	.L_loop
    .hword 0x0000
.L_pool_1:
    .word turn_timer_x + 0xC
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
