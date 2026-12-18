.file "effectTributeForDamage.S"
.thumb
EffectTributeForDamage:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    movs	r6, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r7, #0]
    lsl	r5, r0, #23
    lsr	r1, r5, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GRAVEKEEPER_S_CANNONHOLDER
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    ldr	r0, =CARD_CANNON_SOLDIER
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =0x00000FFF
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_WOODLAND_SPRITE
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, =CARD_TOON_CANNON_SOLDIER
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_ULTIMATE_BASEBALL_KID
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #223
    cmp	r1, r0
    beq	.L_skip_8
    add	r0, #153
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_skip_6
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_CASTLE_GATE
    cmp	r1, r0
    beq	.L_skip_9
    add	r0, #212
.L_skip_5:
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    lsr	r0, r5, #24
    bl	F_08018850
.L_skip_10:
    ldrb	r0, [r7, #10]
    lsl	r6, r0, #8
    ldrb	r0, [r7, #9]
    orr	r6, r0
    b	.L_skip_6
.L_skip_3:
    movs	r6, #250
    lsl	r6, r6, #1
    b	.L_skip_6
.L_skip:
    movs	r6, #175
    lsl	r6, r6, #2
    b	.L_skip_6
.L_skip_8:
    movs	r6, #200
    lsl	r6, r6, #2
.L_skip_6:
    ldrb	r7, [r7, #0]
    lsl	r1, r7, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    add	r1, r6, #0
    bl	F_0801ABF0
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
