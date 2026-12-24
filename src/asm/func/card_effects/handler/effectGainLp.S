.file "effectGainLp.S"
.thumb
EffectGainLp:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #24
    mov	r8, r0
    movs	r0, #8
    mov	r1, r8
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    mov	r0, r8
    ldrh	r0, [r0, #0]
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BLUE_MEDICINE
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =CARD_GOBLINS_SECRET_REMEDY
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #2
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #172
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_skip_2
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_DIAN_KETO_THE_CURE_MASTER
    cmp	r1, r0
    beq	.L_skip_9
    cmp	r1, r0
    blt	.L_skip_10
    ldr	r0, =CARD_SKULL_MARK_LADYBUG
    cmp	r1, r0
    beq	.L_skip_9
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_ZOLGA
    cmp	r1, r0
    beq	.L_skip_11
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #159
    cmp	r1, r0
    beq	.L_skip_10
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #53
    cmp	r1, r0
    beq	.L_skip_14
    b	.L_skip_2
    .ltorg
.L_skip_13:
    ldr	r0, =CARD_MARIE_THE_FALLEN_ONE
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_2
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_BURNING_ALGAE
    cmp	r1, r0
    bne	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    cmp	r1, r0
    bgt	.L_skip_17
    sub	r0, #85
    cmp	r1, r0
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_MYSTIK_WOK
    cmp	r1, r0
    bne	.L_skip_20
    b	.L_skip_21
.L_skip_20:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #200
    b	.L_skip_22
.L_skip_3:
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #200
    lsl	r1, r1, #1
    b	.L_skip_22
.L_skip_8:
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #1
    b	.L_skip_22
.L_skip_5:
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #150
    lsl	r1, r1, #2
    b	.L_skip_22
.L_skip_10:
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #200
    lsl	r1, r1, #2
    b	.L_skip_22
.L_skip_9:
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
.L_loop_4:
    movs	r1, #250
    lsl	r1, r1, #2
    b	.L_skip_22
.L_skip_11:
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #3
    b	.L_skip_22
.L_skip_14:
    movs	r5, #0
    add	r2, sp, #16
    mov	sl, r2
    movs	r6, #1
.L_loop:
    cmp	r5, #0
    beq	.L_skip_23
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    sub	r4, r6, r0
    b	.L_skip_24
.L_skip_23:
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r4, r0, #31
.L_skip_24:
    add	r2, r6, #0
    lsl	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #14
    str	r0, [sp, #0]
    movs	r0, #0
    str	r0, [sp, #4]
    mov	r0, sp
    add	r0, r0, r4
    add	r0, #12
    str	r0, [sp, #8]
    ldr	r0, =CARD_FIRE_PRINCESS
    movs	r1, #255
    movs	r3, #1
    bl	FindCardInZones
    lsl	r1, r4, #2
    add	r1, sl
    str	r0, [r1, #0]
    movs	r0, #41
    cmp	r4, #0
    beq	.L_skip_25
    ldr	r0, =0x00008029
.L_skip_25:
    movs	r1, #250
    lsl	r1, r1, #2
    movs	r2, #0
    bl	QueueActionParams
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop
    movs	r5, #0
.L_loop_3:
    cmp	r5, #0
    beq	.L_skip_26
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r4, r1, r0
    b	.L_skip_27
    .ltorg
.L_skip_26:
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r4, r0, #31
.L_skip_27:
    lsl	r0, r4, #2
    mov	r1, sl
    add	r6, r0, r1
    ldr	r0, [r6, #0]
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    ble	.L_skip_28
    mov	r1, sp
    add	r1, r1, r4
    add	r1, #12
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_28
    add	r1, r0, #0
    add	r0, r4, #0
    bl	QueueHighlightCard
    movs	r5, #0
    ldr	r0, [r6, #0]
    cmp	r5, r0
    bge	.L_skip_28
    movs	r7, #1
.L_loop_2:
    sub	r0, r7, r4
    movs	r1, #250
    lsl	r1, r1, #1
    bl	InflictDamage
    add	r5, #1
    ldr	r0, [r6, #0]
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_28:
    mov	r5, r9
    cmp	r5, #1
    ble	.L_loop_3
    b	.L_skip_2
.L_skip_16:
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    b	.L_loop_4
.L_skip_19:
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r2, r8
    ldrb	r2, [r2, #10]
    lsl	r1, r2, #8
    mov	r3, r8
    ldrb	r3, [r3, #9]
    b	.L_skip_29
.L_skip_21:
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r2, r8
    ldrb	r1, [r2, #10]
    add	r1, #1
    lsl	r1, r1, #1
    add	r2, #9
    add	r3, r2, r1
    add	r1, #1
    add	r2, r2, r1
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #8
    ldrb	r3, [r3, #0]
.L_skip_29:
    orr	r1, r3
.L_skip_22:
    bl	GainLifePoints
.L_skip_2:
    movs	r0, #0
    add	sp, #24
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
