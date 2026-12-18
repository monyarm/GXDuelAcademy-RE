.file "costPayLp.S"
.thumb
CostPayLp:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    movs	r5, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r6, #0]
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
    ldr	r0, =CARD_INJECTION_FAIRY_LILY
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #233
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =CARD_CYBER_STEIN
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #18
    b	.L_skip_7
    .ltorg
.L_skip_6:
    movs	r0, #141
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_8
    add	r0, #245
    cmp	r1, r0
    beq	.L_skip_9
    b	.L_skip_10
.L_skip_4:
    ldr	r0, =CARD_DELINQUENT_DUO
    cmp	r1, r0
    bgt	.L_skip_11
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_3
    sub	r0, #37
    b	.L_skip_7
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_PREMATURE_BURIAL
    cmp	r1, r0
    beq	.L_skip_9
    add	r0, #45
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #254
    cmp	r1, r0
    beq	.L_skip_13
    cmp	r1, r0
    bgt	.L_skip_14
    sub	r0, #246
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #175
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r0, =CARD_MAGICAL_SCIENTIST
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #131
    cmp	r1, r0
    beq	.L_skip
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_RE_FUSION
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_9
    ldr	r0, =CARD_RETURN_ZOMBIE
    cmp	r1, r0
    beq	.L_skip_16
    b	.L_skip_10
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_BATTERY_CHARGER
    cmp	r1, r0
    beq	.L_skip_16
    add	r0, #86
.L_skip_7:
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    movs	r5, #250
    lsl	r5, r5, #1
    b	.L_skip_17
.L_skip_9:
    movs	r5, #200
    lsl	r5, r5, #2
    b	.L_skip_17
.L_skip_3:
    movs	r5, #250
    lsl	r5, r5, #2
    b	.L_skip_17
.L_skip_13:
    ldr	r5, =0x000005DC
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r5, #250
    lsl	r5, r5, #3
    b	.L_skip_17
.L_skip_8:
    ldr	r5, =0x00000BB8
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r5, =0x00001388
.L_skip_10:
    cmp	r5, #0
    ble	.L_skip_18
.L_skip_17:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    bl	F_0801ABD0
.L_skip_18:
    movs	r0, #1
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
