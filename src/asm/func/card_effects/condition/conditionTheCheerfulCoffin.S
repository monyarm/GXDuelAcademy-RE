.file "conditionTheCheerfulCoffin.S"
.thumb
ConditionTheCheerfulCoffin:
    push	{r4, r5, r6, r7, lr}
    movs	r4, #0
    ldr	r3, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #31
    lsr	r0, r5, #31
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r1, r3
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r6, r3, #0
    cmp	r4, r0
    bge	.L_skip
    mov	ip, r6
    add	r3, r5, #0
    add	r5, r7, #0
    ldr	r0, =0x00002824
    add	r7, r6, r0
.L_loop:
    lsr	r0, r3, #31
    mul	r0, r5
    add	r0, r4, r0
    add	r0, r0, r7
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    add	r1, r2, #0
    mul	r1, r5
    add	r0, r0, r1
    add	r0, ip
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    add	r4, #1
    lsr	r0, r3, #31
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
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
