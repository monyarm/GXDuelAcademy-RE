.file "effectDraw.S"
.thumb
EffectDraw:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    movs	r4, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r3, =card_number_to_id
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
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
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_TOON_MASKED_SORCERER
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =CARD_SKELENGEL
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_5
    ldr	r0, =CARD_ORD_4226
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #243
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_JAR_OF_GREED
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #187
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =0x00001533
    b	.L_skip_9
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_CHAOS_GREED
    cmp	r1, r0
    beq	.L_skip_6
    cmp	r1, r0
    bgt	.L_skip_10
    ldr	r0, =CARD_CARD_OF_SANCTITY
    cmp	r1, r0
    beq	.L_skip_11
    add	r0, #179
    b	.L_skip_9
    .ltorg
.L_skip_10:
    ldr	r0, =CARD_SACRED_CRANE
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #4
.L_skip_9:
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_CORPSE_OF_YATA_GARASU
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_7
    .ltorg
.L_skip_3:
    movs	r4, #1
    b	.L_skip_14
.L_skip_6:
    add	r4, #2
    b	.L_skip_7
.L_skip_11:
    ldrb	r0, [r5, #0]
    lsl	r3, r0, #31
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r6
    add	r1, ip
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r7, #63
    add	r0, r7, #0
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #1
    bgt	.L_skip_7
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r6
    add	r1, ip
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    add	r0, r7, #0
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    movs	r1, #2
    sub	r4, r1, r0
    b	.L_skip_7
.L_skip_13:
    movs	r0, #1
    ldrb	r1, [r5, #9]
    and	r0, r1
    add	r4, r0, #1
.L_skip_7:
    cmp	r4, #0
    ble	.L_skip_2
.L_skip_14:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    add	r1, r4, #0
    bl	F_0801B28C
.L_skip_2:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
