.file "_F_08040820.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r3, =0x000007C6
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip
    movs	r1, #15
    ldrb	r0, [r2, #8]
    and	r1, r0
    cmp	r1, #1
    bne	.L_skip
    ldrb	r0, [r2, #9]
    cmp	r0, #0
    beq	.L_skip
    ldrb	r3, [r2, #0]
    and	r1, r3
    movs	r0, #61
    cmp	r1, #0
    beq	.L_skip_2
    ldr	r0, =0x0000803D
.L_skip_2:
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    ldrb	r2, [r2, #9]
    bl	DrawDialogueNumber
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    bl	CleanupCardActions
    ldrb	r1, [r5, #8]
    lsl	r0, r1, #28
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r7, =PlayerDuelData
    movs	r6, #127
.L_loop:
    add	r0, r5, #0
    add	r0, #9
    add	r0, r0, r4
    ldrb	r3, [r0, #0]
    add	r0, r3, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #13
    bne	.L_skip_5
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    movs	r1, #4
    bl	SendCardToGraveyard
.L_skip_5:
    add	r4, #1
    ldrb	r1, [r5, #8]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r4, r0
    blt	.L_loop
.L_skip_4:
    bl	ProcessCardActions
.L_skip_3:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
