.file "conditionCut5099.S"
.thumb
ConditionCut5099:
@ used only by cut card 5099 (Soul Exchange); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    ldr	r1, =PlayerDuelData
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r0
    movs	r0, #28
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #8
    bne	.L_skip
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	F_08010BEC
    cmp	r0, #0
    beq	.L_skip
    bl	F_0802D130
    cmp	r0, #0
    beq	.L_skip
    movs	r5, #0
.L_loop:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    bl	F_0800E874
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    beq	.L_skip_2
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    bl	F_0800E888
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_4268
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #173
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_CANNON_SOLDIER
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, =CARD_TOON_CANNON_SOLDIER
    cmp	r1, r0
    bne	.L_skip_2
.L_skip_3:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    ldr	r7, =PlayerDuelData
    ldrb	r6, [r6, #0]
    lsl	r3, r6, #31
    lsr	r0, r3, #31
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r0, r0, r7
    ldr	r1, =0x00002AA5
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    cmp	r0, #0
    blt	.L_skip
    movs	r5, #0
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    bge	.L_skip
    add	r6, r7, #0
.L_loop_2:
    add	r5, #1
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop_2
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
