.file "effectBurn.S"
.thumb
EffectBurn:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r3, =card_number_to_id
    ldr	r2, =Duelist
    mov	r8, r2
    ldrh	r0, [r5, #0]
    lsl	r6, r0, #23
    lsr	r1, r6, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mov	ip, r2
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GRAVEKEEPERS_CURSE
    cmp	r1, r0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r1, r0
    bgt	.L_skip_5
    ldr	r0, =CARD_ORD_4540
    cmp	r1, r0
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #189
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    cmp	r1, r0
    bgt	.L_skip_11
    sub	r0, #2
    cmp	r1, r0
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    add	r0, #1
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r0, #136
    lsl	r0, r0, #5
    cmp	r1, r0
    bne	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_17
    b	.L_skip_18
.L_skip_17:
    b	.L_skip_2
.L_skip_8:
    ldr	r0, =CARD_FIRE_SORCERER
    cmp	r1, r0
    bgt	.L_skip_19
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_20
    b	.L_skip_16
.L_skip_20:
    ldr	r0, =CARD_RAIMEI
    cmp	r1, r0
    beq	.L_skip_21
    add	r0, #30
    cmp	r1, r0
    bne	.L_skip_22
    b	.L_skip_23
.L_skip_22:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    movs	r0, #163
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_7
    add	r0, #197
.L_skip_14:
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_5:
    ldr	r0, =CARD_GOBLIN_THIEF
    cmp	r1, r0
    bne	.L_skip_24
    b	.L_skip_25
.L_skip_24:
    cmp	r1, r0
    bgt	.L_skip_26
    sub	r0, #133
    cmp	r1, r0
    bne	.L_skip_27
    b	.L_skip_28
.L_skip_27:
    cmp	r1, r0
    bgt	.L_skip_29
    sub	r0, #191
    cmp	r1, r0
    bne	.L_skip_30
    b	.L_skip_31
.L_skip_30:
    add	r0, #168
    cmp	r1, r0
    beq	.L_skip_32
    b	.L_skip_2
    .ltorg
.L_skip_29:
    ldr	r0, =CARD_STEALTH_BIRD
    cmp	r1, r0
    beq	.L_skip_7
    add	r0, #84
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    ldr	r0, =CARD_MINE_GOLEM
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_33
    ldr	r0, =CARD_MARSHMALLON
    cmp	r1, r0
    beq	.L_skip_7
    add	r0, #148
    cmp	r1, r0
    bne	.L_skip_34
    b	.L_skip_35
.L_skip_34:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_33:
    ldr	r0, =CARD_GIANT_KOZAKY
    cmp	r1, r0
    bne	.L_skip_36
    b	.L_skip_37
.L_skip_36:
    cmp	r1, r0
    bgt	.L_skip_38
    sub	r0, #61
    cmp	r1, r0
    beq	.L_skip_39
    b	.L_skip_2
    .ltorg
.L_skip_38:
    ldr	r0, =CARD_MAGICAL_EXPLOSION
    cmp	r1, r0
    bne	.L_skip_40
    b	.L_skip_41
.L_skip_40:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #200
    bl	InflictDamage
    b	.L_skip_2
.L_skip_21:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #150
    lsl	r1, r1, #1
    bl	InflictDamage
    b	.L_skip_2
.L_skip_4:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    b	.L_skip_42
.L_skip_10:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #150
    lsl	r1, r1, #2
    bl	InflictDamage
    b	.L_skip_2
.L_skip_16:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #200
    lsl	r1, r1, #2
    bl	InflictDamage
    b	.L_skip_2
.L_skip_7:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    b	.L_skip_43
.L_skip_32:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r1, =0x000005DC
    bl	InflictDamage
    b	.L_skip_2
    .ltorg
.L_skip_28:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r1, =0x00000BB8
    bl	InflictDamage
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldrb	r3, [r5, #0]
    lsl	r1, r3, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #250
    lsl	r1, r1, #2
    bl	InflictDamage
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
.L_skip_42:
    movs	r1, #250
    lsl	r1, r1, #1
    bl	InflictDamage
    b	.L_skip_2
.L_skip_39:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
.L_skip_43:
    movs	r1, #250
    lsl	r1, r1, #2
    bl	InflictDamage
    b	.L_skip_2
.L_skip_23:
    ldrb	r5, [r5, #0]
    lsl	r3, r5, #31
    lsr	r0, r3, #31
    movs	r4, #1
    sub	r0, r4, r0
    mov	r1, ip
    mul	r1, r0
    add	r1, r8
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r5, #63
    add	r0, r5, #0
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip_44
    b	.L_skip_2
.L_skip_44:
    lsr	r0, r3, #31
    sub	r0, r4, r0
    lsr	r1, r3, #31
    sub	r1, r4, r1
    mov	r2, ip
    mul	r2, r1
    add	r2, r8
    ldrb	r1, [r2, #27]
    lsr	r3, r1, #7
    add	r1, r5, #0
    ldrb	r2, [r2, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r3
    movs	r2, #200
    b	.L_skip_45
.L_skip_31:
    ldrb	r5, [r5, #0]
    lsl	r3, r5, #31
    lsr	r0, r3, #31
    movs	r4, #1
    sub	r0, r4, r0
    mov	r1, ip
    mul	r1, r0
    add	r1, r8
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r5, #63
    add	r0, r5, #0
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip_46
    b	.L_skip_2
.L_skip_46:
    lsr	r0, r3, #31
    sub	r0, r4, r0
    lsr	r1, r3, #31
    sub	r1, r4, r1
    mov	r2, ip
    mul	r2, r1
    add	r1, r2, #0
    add	r1, r8
    ldrb	r2, [r1, #27]
    lsr	r3, r2, #7
    add	r2, r5, #0
    ldrb	r1, [r1, #28]
    and	r2, r1
    lsl	r2, r2, #1
    orr	r2, r3
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #3
    add	r1, r1, r2
    lsl	r1, r1, #4
    bl	InflictDamage
    b	.L_skip_2
.L_skip_25:
    ldrb	r3, [r5, #0]
    lsl	r1, r3, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r4, #250
    lsl	r4, r4, #1
    add	r1, r4, #0
    bl	InflictDamage
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    add	r1, r4, #0
    bl	GainLifePoints
    b	.L_skip_2
.L_skip_35:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r0, r1, #31
    movs	r2, #1
    sub	r0, r2, r0
    mov	r3, ip
    mul	r3, r0
    add	r0, r3, #0
    add	r0, r8
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip_2
    lsr	r0, r1, #31
    sub	r0, r2, r0
    lsr	r1, r1, #31
    sub	r1, r2, r1
    mov	r2, ip
    mul	r2, r1
    add	r1, r2, #0
    add	r1, r8
    ldr	r1, [r1, #28]
    lsl	r1, r1, #12
    lsr	r1, r1, #25
    movs	r2, #100
.L_skip_45:
    mul	r1, r2
    bl	InflictDamage
    b	.L_skip_2
.L_skip_37:
    ldrb	r5, [r5, #0]
    lsl	r4, r5, #31
    lsr	r4, r4, #31
    lsr	r0, r6, #24
    bl	GetOriginalAtk
    add	r1, r0, #0
    add	r0, r4, #0
    bl	InflictDamage
    b	.L_skip_2
.L_skip_41:
    movs	r7, #0
    movs	r6, #0
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r3, ip
    mul	r3, r0
    add	r0, r3, #0
    add	r0, r8
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    mov	r9, r1
    cmp	r7, r0
    bge	.L_skip_47
    mov	r5, r8
    mov	r0, r9
    lsl	r3, r0, #31
    mov	r4, ip
    ldr	r1, =Duelist_graveyard
    add	r1, r1, r5
    mov	ip, r1
.L_loop:
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r6, r1
    add	r1, ip
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r6, r1
    add	r1, ip
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r2, r2, r0
    add	r2, r2, r5
    add	r2, #48
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #27
    cmp	r0, #22
    bne	.L_skip_48
    add	r7, #1
.L_skip_48:
    add	r6, #1
    lsr	r0, r3, #31
    mul	r0, r4
    add	r0, r0, r5
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
.L_skip_47:
    cmp	r7, #0
    ble	.L_skip_2
    mov	r2, r9
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #200
    mul	r1, r7
    bl	InflictDamage
.L_skip_2:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
