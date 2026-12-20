.file "isOncePerTurnEffectMonster.S"
.thumb
IsOncePerTurnEffectMonster:
    push	{r4, lr}
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r1, #127
    and	r1, r0
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r0
    asr	r1, r1, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    movs	r0, #193
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    ldr	r0, =CARD_KARATE_MAN
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #182
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =0x00000FB6
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_THOUSAND_EYES_RESTRICT
    cmp	r1, r0
    beq	.L_skip
    add	r0, #9
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_CHAOS_SORCERER
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_6
    ldr	r0, =CARD_BAZOO_THE_SOUL_EATER
    cmp	r1, r0
    beq	.L_skip
    ldr	r0, =0x00001696
    b	.L_skip_5
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_BLOWBACK_DRAGON
    cmp	r1, r0
    beq	.L_skip
    add	r0, #67
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #90
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #52
    cmp	r1, r0
    beq	.L_skip
    add	r0, #26
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_GATLING_DRAGON
    cmp	r1, r0
    beq	.L_skip
    add	r0, #78
.L_skip_5:
    cmp	r1, r0
    beq	.L_skip
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_B_E_S_CRYSTAL_CORE
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #34
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_9
    b	.L_skip
    .ltorg
.L_skip_10:
    ldr	r0, =CARD_PROTECTIVE_SOUL_AILIN
    cmp	r1, r0
    beq	.L_skip
    add	r0, #8
    cmp	r1, r0
    bne	.L_skip_9
.L_skip:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_9:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
