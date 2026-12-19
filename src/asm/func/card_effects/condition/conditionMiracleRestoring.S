.file "conditionMiracleRestoring.S"
.thumb
ConditionMiracleRestoring:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    add	r7, r1, #0
    movs	r5, #0
    movs	r3, #0
    ldr	r6, =PlayerDuelData
.L_loop_2:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r3, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_4
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r6
    add	r0, #59
    ldrb	r0, [r0, #0]
    add	r5, r0, r5
    cmp	r5, #1
    ble	.L_skip_4
    add	r0, r4, #0
    add	r1, r7, #0
    bl	ConditionGraveyardHasMonster
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_4
    .ltorg
.L_skip_4:
    add	r3, #1
    cmp	r3, #9
    ble	.L_loop_2
    movs	r0, #0
.L_return_4:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
