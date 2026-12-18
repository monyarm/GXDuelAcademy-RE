.file "conditionBattleDamage.S"
.thumb
ConditionBattleDamage:
@ name: low confidence, shared by Dark Blade the Dragon Knight; Kycoo the Ghost Destroyer
    push	{lr}
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #31
    lsr	r1, r3, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip_2
    lsr	r0, r3, #31
    bl	F_0802D1C0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r1}
    bx	r1
    .hword 0x0000
