.file "canTargetSolarRay.S"
.thumb
CanTargetSolarRay:
    push	{r4, r5, r6, r7, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r6, r1, #0
    ldr	r5, =PlayerDuelData
    movs	r7, #127
    and	r1, r7
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r4, #128
    add	r1, r6, #0
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r5
    ldr	r1, [r2, #48]
    lsl	r3, r1, #12
    lsr	r1, r3, #24
    and	r4, r1
    lsl	r4, r4, #16
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r4, r4, #23
    lsr	r0, r0, #31
    cmp	r4, r0
    bne	.L_skip_5
    lsr	r1, r3, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_5
    add	r0, r6, #0
    movs	r1, #1
    bl	F_0800DDC0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_3
    .ltorg
.L_skip_5:
    movs	r0, #0
.L_return_3:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
