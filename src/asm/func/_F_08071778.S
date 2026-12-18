.file "_F_08071778.S"
.thumb
F_08071778:
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldr	r5, =UnkRam_0201FC90
    ldrb	r0, [r4, #0]
    lsl	r2, r0, #13
    ldr	r0, [r5, #0]
    ldr	r1, =0xFFE01FFF
    and	r0, r1
    orr	r0, r2
    str	r0, [r5, #0]
    ldrb	r2, [r4, #1]
    lsl	r1, r2, #5
    ldr	r0, =0xFFFFE01F
    ldrh	r3, [r5, #2]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r5, #2]
    ldrb	r0, [r4, #2]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    add	r0, r5, #0
    movs	r1, #1
    movs	r2, #0
    bl	F_080205E0
    ldr	r2, [r5, #32]
    ldr	r0, [r5, #56]
    sub	r2, r2, r0
    ldr	r1, =0x00001FFF
    and	r1, r2
    lsl	r1, r1, #3
    movs	r0, #7
    ldrh	r3, [r4, #2]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r4, #2]
    lsr	r2, r2, #13
    strb	r2, [r4, #4]
    add	r0, r5, #0
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #1
    movs	r0, #7
    neg	r0, r0
    ldrb	r2, [r4, #2]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #2]
    lsl	r0, r0, #29
    lsr	r2, r0, #30
    add	r1, r5, #0
    add	r1, #60
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #2
    orr	r1, r2
    b	.L_skip_2
    .ltorg
.L_skip:
    add	r1, r2, #0
.L_skip_2:
    lsl	r1, r1, #1
    movs	r0, #7
    neg	r0, r0
    ldrb	r3, [r4, #2]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #2]
    ldr	r3, =PlayerDuelData
    ldr	r2, [r5, #0]
    lsl	r2, r2, #11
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
    lsr	r1, r0, #17
    ldr	r0, =CARD_D_D_CRAZY_BEAST
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =CARD_DIMENSIONAL_WARRIOR
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_return
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_D_D_WARRIOR_LADY
    cmp	r1, r0
    bne	.L_return
.L_skip_3:
    ldrb	r2, [r4, #2]
    lsl	r1, r2, #29
    lsr	r1, r1, #30
    movs	r0, #1
    orr	r1, r0
    lsl	r1, r1, #1
    sub	r0, #8
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #2]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
