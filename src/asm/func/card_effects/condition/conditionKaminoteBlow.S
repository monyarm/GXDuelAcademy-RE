.file "conditionKaminoteBlow.S"
.thumb
ConditionKaminoteBlow:
    push	{r4, r5, r6, r7, lr}
    movs	r3, #0
    ldr	r4, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #31
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r7, r4, r0
    ldr	r6, =card_number_to_id
.L_loop:
    lsr	r1, r5, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r3, r0
    add	r0, r0, r7
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r4
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r6
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CHU_SKE_THE_MOUSE_FIGHTER
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    blt	.L_skip
    add	r0, #95
    cmp	r1, r0
    bgt	.L_skip
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip
.L_skip_2:
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
