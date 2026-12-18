.file "costDiscardOne.S"
.thumb
CostDiscardOne:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r6, #1
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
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
    ldr	r0, =CARD_XYZ_DRAGON_CANNON
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    ldr	r0, =CARD_LIGHTNING_VORTEX
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_3
    ldr	r0, =CARD_MAGIC_JAMMER
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #6
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_FINAL_DESTINY
    cmp	r1, r0
    beq	.L_skip_6
    add	r0, #5
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_RAIGEKI_BREAK
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #204
    cmp	r1, r0
    beq	.L_skip
    add	r0, #202
    b	.L_skip_5
    .ltorg
.L_skip_9:
    ldr	r0, =0x000015AD
    b	.L_skip_10
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_ORD_5729
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_11
    sub	r0, #101
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #2
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_8
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_TRIBE_INFECTING_VIRUS
    cmp	r1, r0
    beq	.L_skip
    add	r0, #67
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_A_FEATHER_OF_THE_PHOENIX
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #53
.L_skip_10:
    cmp	r1, r0
    beq	.L_skip
    add	r0, #4
.L_skip_5:
    cmp	r1, r0
    beq	.L_skip
    b	.L_skip_8
    .ltorg
.L_skip_13:
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    beq	.L_skip
    add	r0, #100
    cmp	r1, r0
    bne	.L_skip_8
.L_skip:
    movs	r6, #1
    b	.L_skip_14
    .ltorg
.L_skip_7:
    movs	r6, #2
    b	.L_skip_14
.L_skip_6:
    movs	r6, #5
.L_skip_8:
    cmp	r6, #0
    ble	.L_skip_15
.L_skip_14:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    add	r1, r6, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_08026AA4
.L_skip_15:
    movs	r0, #1
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
