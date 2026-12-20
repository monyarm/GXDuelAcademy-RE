.file "isFlipMonster.S"
.thumb
IsFlipMonster:
    lsl	r0, r0, #16
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_5429
    cmp	r1, r0
    bgt	.L_skip
    sub	r0, #2
    cmp	r1, r0
    bge	.L_skip_2
    sub	r0, #12
    cmp	r1, r0
    blt	.L_skip_3
    add	r0, #1
    cmp	r1, r0
    ble	.L_skip_2
    add	r0, #6
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #4
    cmp	r1, r0
    blt	.L_skip_3
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =CARD_MOAI_INTERCEPTOR_CANNONS
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =CARD_STEALTH_BIRD
    cmp	r1, r0
    beq	.L_skip_2
    ldr	r0, =CARD_GOLEM_SENTRY
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_GUARDIAN_STATUE
    cmp	r1, r0
    blt	.L_skip_3
    add	r0, #1
    cmp	r1, r0
    ble	.L_skip_2
    add	r0, #2
    cmp	r1, r0
    bne	.L_skip_3
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    bx	lr
