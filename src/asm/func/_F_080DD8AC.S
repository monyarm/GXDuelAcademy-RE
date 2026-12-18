.file "_F_080DD8AC.S"
.thumb
F_080DD8AC:
    lsl	r0, r0, #16
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GREN_MAJU_DA_EIZA
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    ldr	r0, =CARD_GRADIUS_OPTION
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_3
    ldr	r0, =CARD_ORD_5000
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_3:
    ldr	r0, =0x00001654
    b	.L_skip_5
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_KING_OF_THE_SKULL_SERVANTS
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #21
    cmp	r1, r0
    beq	.L_skip
    add	r0, #4
.L_skip_5:
    cmp	r1, r0
    beq	.L_skip
    b	.L_skip_4
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_UFOROID_FIGHTER
    cmp	r1, r0
    beq	.L_skip
    add	r0, #32
    cmp	r1, r0
    bne	.L_skip_4
.L_skip:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    bx	lr
