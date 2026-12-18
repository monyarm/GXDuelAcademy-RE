.file "conditionInjectionFairyLily.S"
.thumb
ConditionInjectionFairyLily:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    movs	r2, #250
    lsl	r2, r2, #3
    bl	F_08030280
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldrh	r1, [r4, #0]
    lsl	r3, r1, #23
    lsr	r1, r3, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, ip
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, ip
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r0, [r4, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #144
    lsl	r1, r1, #10
    cmp	r0, r1
    bne	.L_skip
    lsr	r0, r3, #24
    ldrh	r2, [r4, #4]
    cmp	r2, r0
    beq	.L_skip_2
    ldrh	r4, [r4, #6]
    cmp	r4, r0
    bne	.L_skip
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
