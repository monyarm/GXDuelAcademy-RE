.file "conditionReload.S"
.thumb
ConditionReload:
    push	{r4, r5, r6, r7, lr}
    add	r3, r0, #0
    add	r7, r1, #0
    ldr	r6, =PlayerDuelData
    ldrb	r0, [r3, #0]
    lsl	r4, r0, #31
    lsr	r0, r4, #31
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    bne	.L_skip_2
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r6
    ldr	r2, =0x00002824
    add	r1, r1, r2
    ldrh	r2, [r3, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    ldrb	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    add	r0, r3, #0
    add	r1, r7, #0
    bl	ConditionCanDraw
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
