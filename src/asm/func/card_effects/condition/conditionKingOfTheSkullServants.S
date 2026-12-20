.file "conditionKingOfTheSkullServants.S"
.thumb
ConditionKingOfTheSkullServants:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CanBanishFromGraveyard
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r6, =card_number_to_id
    ldr	r5, =Duelist
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r3, r2, #24
    movs	r1, #127
    and	r1, r3
    lsl	r3, r1, #2
    add	r3, r3, r1
    lsl	r3, r3, #4
    lsr	r4, r2, #24
    movs	r1, #128
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r4, =DUELIST_SIZE
    mul	r1, r4
    add	r3, r3, r1
    add	r3, r3, r5
    ldrh	r3, [r3, #36]
    lsl	r1, r3, #17
    lsr	r1, r1, #16
    add	r1, r1, r6
    ldrh	r1, [r1, #0]
    lsr	r2, r2, #24
    bl	CountEffectCandidates
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
