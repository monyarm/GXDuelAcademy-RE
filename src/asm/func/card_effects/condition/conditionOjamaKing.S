.file "conditionOjamaKing.S"
.thumb
ConditionOjamaKing:
    push	{r4, r5, r6, lr}
    movs	r2, #0
    ldr	r5, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #31
    movs	r4, #1
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r6, r5, r0
.L_loop_3:
    lsr	r0, r3, #31
    sub	r0, r4, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r2, r0
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    bne	.L_skip_3
    lsr	r0, r3, #31
    sub	r0, r4, r0
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r5
    sub	r1, #30
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    asr	r0, r2
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r2, #1
    cmp	r2, #4
    ble	.L_loop_3
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
