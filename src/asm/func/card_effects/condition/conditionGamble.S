.file "conditionGamble.S"
.thumb
ConditionGamble:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    mov	ip, r1
    ldr	r7, =PlayerDuelData
    ldrb	r0, [r6, #0]
    lsl	r3, r0, #31
    lsr	r1, r3, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r5, #63
    add	r0, r5, #0
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #5
    bls	.L_skip
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    add	r0, r5, #0
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #2
    bhi	.L_skip
    add	r0, r6, #0
    mov	r1, ip
    bl	ConditionCanDraw
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
