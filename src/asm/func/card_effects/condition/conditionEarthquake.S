.file "conditionEarthquake.S"
.thumb
ConditionEarthquake:
    push	{r4, r5, r6, r7, lr}
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r7, r6, r0
.L_loop_4:
    movs	r4, #0
    movs	r0, #11
    mul	r0, r5
    add	r3, r0, r7
.L_loop_3:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_5
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r6
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_5
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_5
    movs	r0, #1
    b	.L_return_3
    .ltorg
.L_skip_5:
    add	r3, #1
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_3
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_4
    movs	r0, #0
.L_return_3:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
