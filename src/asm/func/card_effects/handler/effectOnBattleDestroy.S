.file "effectOnBattleDestroy.S"
.thumb
EffectOnBattleDestroy:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    ldrh	r5, [r4, #4]
    ldrh	r0, [r4, #6]
    mov	r8, r0
    cmp	r5, #255
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =card_number_to_id
    mov	r9, r0
    ldr	r0, =Duelist
    mov	ip, r0
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_NEEDLE_BURROWER
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_4
    sub	r0, #63
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_ELEMENTAL_HERO_FLAME_WINGMAN
    cmp	r1, r0
    beq	.L_skip_6
    cmp	r1, r0
    bgt	.L_skip_7
    ldr	r0, =CARD_ABSORBING_KID_FROM_THE_SKY
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_ELEMENTAL_HERO_SHINING_FLARE_WINGMAN
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_2
    .ltorg
.L_skip_5:
    ldrb	r4, [r4, #0]
    lsl	r4, r4, #31
    lsr	r4, r4, #31
    add	r0, r5, #0
    bl	GetOriginalAtk
    add	r1, r0, #0
    add	r0, r4, #0
    bl	GainLifePoints
    b	.L_skip_2
.L_skip_4:
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    add	r2, r5, #0
    and	r2, r7
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    and	r5, r3
    asr	r2, r5, #7
    mul	r2, r6
    add	r1, r1, r2
    add	r1, ip
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #28
    lsr	r2, r2, #28
    lsl	r1, r2, #5
    sub	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r2
    lsl	r1, r1, #2
    bl	InflictDamage
    b	.L_skip_2
.L_skip_8:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r2, r5, #0
    and	r2, r7
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    and	r5, r3
    asr	r2, r5, #7
    mul	r2, r6
    add	r1, r1, r2
    add	r1, ip
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r1, r2, #4
    sub	r1, r1, r2
    lsl	r1, r1, #2
    bl	GainLifePoints
    b	.L_skip_2
.L_skip_6:
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    mov	r1, r8
    bl	InflictDamage
.L_skip_2:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
