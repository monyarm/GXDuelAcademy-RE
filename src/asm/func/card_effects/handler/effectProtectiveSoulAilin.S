.file "effectProtectiveSoulAilin.S"
.thumb
EffectProtectiveSoulAilin:
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldrb	r2, [r5, #1]
    lsl	r0, r2, #27
    lsr	r0, r0, #28
    cmp	r0, #3
    beq	.L_skip
    cmp	r0, #6
    bne	.L_skip_2
    ldrb	r0, [r5, #9]
    cmp	r0, #0
    beq	.L_skip_3
    cmp	r0, #1
    beq	.L_skip
    b	.L_skip_2
.L_skip_3:
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    bl	F_08018850
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r4, =PlayerDuelData
    ldrh	r5, [r5, #0]
    lsl	r3, r5, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    add	r2, #60
    ldrb	r1, [r2, #0]
    movs	r2, #0
    movs	r3, #0
    bl	F_0801A36C
    b	.L_skip_2
    .ltorg
.L_skip:
    add	r0, r5, #0
    bl	EffectUnion
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
