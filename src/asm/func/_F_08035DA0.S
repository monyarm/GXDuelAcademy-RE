.file "_F_08035DA0.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    bl	EffectActivationGatekeeper
    cmp	r0, #0
    beq	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    bl	CountEmptyFieldSlots
    cmp	r0, #2
    ble	.L_skip
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, lr}
    sub	sp, #8
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, =0x0000129E
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r3, #1
    add	r2, r3, #0
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    str	r3, [sp, #4]
    movs	r1, #255
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #0
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_08032578
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_skip_3:
    add	sp, #8
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #59
    ldrb	r1, [r1, #0]
    cmp	r1, #2
    bls	.L_skip_4
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return_2:
    bx	lr
