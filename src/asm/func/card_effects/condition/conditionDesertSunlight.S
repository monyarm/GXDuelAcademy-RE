.file "conditionDesertSunlight.S"
.thumb
ConditionDesertSunlight:
    push	{r4, r5, r6, lr}
    movs	r3, #0
    ldr	r4, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #31
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r6, r4, r0
.L_loop_3:
    lsr	r1, r5, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r3, r0
    add	r0, r0, r6
    ldrb	r2, [r0, #0]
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
    add	r0, r0, r4
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_6
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_5
.L_skip_6:
    movs	r0, #1
    b	.L_return_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop_3
    movs	r0, #0
.L_return_3:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
