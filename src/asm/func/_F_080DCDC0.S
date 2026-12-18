.file "_F_080DCDC0.S"
.thumb
F_080DCDC0:
    lsl	r0, r0, #16
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BLUE_EYES_TOON_DRAGON
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    ble	.L_skip_2
    ldr	r0, =CARD_TOON_DARK_MAGICIAN_GIRL
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    blt	.L_skip_4
    add	r0, #28
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #3
    cmp	r1, r0
    blt	.L_skip_4
    movs	r0, #3
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_TOON_SUMMONED_SKULL
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #2
    cmp	r1, r0
    blt	.L_skip_4
.L_skip:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #2
    b	.L_return
.L_skip_4:
    movs	r0, #0
.L_return:
    bx	lr
