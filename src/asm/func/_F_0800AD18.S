.file "_F_0800AD18.S"
.thumb
F_0800AD18:
    push	{r4, lr}
    ldr	r4, =DuelState
    ldrh	r0, [r4, #8]
    ldrb	r1, [r4, #14]
    add	r2, r4, #0
    cmp	r1, #0
    beq	.L_skip
    cmp	r1, #1
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =card_number_to_id
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_UMIIRUKA
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_5
    ldr	r0, =CARD_SOGEN
    cmp	r1, r0
    beq	.L_skip_6
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #2
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #1
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_YAMI
    cmp	r1, r0
    beq	.L_skip_12
    cmp	r1, r0
    blt	.L_skip_13
    ldr	r0, =CARD_CHORUS_OF_SANCTUARY
    cmp	r1, r0
    beq	.L_skip_14
    add	r0, #33
    cmp	r1, r0
    beq	.L_skip_15
    b	.L_skip_11
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_FUSION_GATE
    cmp	r1, r0
    beq	.L_skip_16
    cmp	r1, r0
    bgt	.L_skip_17
    ldr	r0, =CARD_RISING_AIR_CURRENT
    cmp	r1, r0
    beq	.L_skip_18
    cmp	r1, r0
    blt	.L_skip_19
    add	r0, #1
    cmp	r1, r0
    beq	.L_skip_20
    add	r0, #1
    cmp	r1, r0
    beq	.L_skip_21
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_THE_SANCTUARY_IN_THE_SKY
    cmp	r1, r0
    beq	.L_skip_22
    cmp	r1, r0
    bgt	.L_skip_23
    ldr	r0, =CARD_A_LEGENDARY_OCEAN
    cmp	r1, r0
    beq	.L_skip_24
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldr	r0, =CARD_HARPIES_HUNTING_GROUND
    cmp	r1, r0
    beq	.L_skip_25
    add	r0, #192
    cmp	r1, r0
    beq	.L_skip_26
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r1, #1
    b	.L_skip_27
.L_skip_8:
    movs	r1, #2
    b	.L_skip_27
.L_skip_9:
    movs	r1, #3
    b	.L_skip_27
.L_skip_6:
    movs	r1, #4
    b	.L_skip_27
.L_skip_13:
    movs	r1, #5
    b	.L_skip_27
.L_skip_12:
    movs	r1, #6
    b	.L_skip_27
.L_skip_14:
    movs	r1, #7
    b	.L_skip_27
.L_skip_15:
    movs	r1, #8
    b	.L_skip_27
.L_skip_4:
    movs	r1, #9
    b	.L_skip_27
.L_skip_19:
    movs	r1, #10
    b	.L_skip_27
.L_skip_18:
    movs	r1, #11
    b	.L_skip_27
.L_skip_20:
    movs	r1, #12
    b	.L_skip_27
.L_skip_21:
    movs	r1, #13
    b	.L_skip_27
.L_skip_16:
    movs	r1, #14
    b	.L_skip_27
.L_skip_24:
    movs	r1, #15
    b	.L_skip_27
.L_skip_22:
    movs	r1, #16
    b	.L_skip_27
.L_skip_25:
    movs	r1, #17
    b	.L_skip_27
.L_skip_26:
    movs	r1, #18
    b	.L_skip_27
.L_skip_11:
    movs	r1, #0
.L_skip_27:
    ldr	r0, =DuelFieldState
    strh	r1, [r0, #8]
    ldrb	r0, [r2, #14]
    add	r0, #1
    strb	r0, [r2, #14]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #8]
    bl	F_08099C84
    cmp	r0, #0
    beq	.L_return
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
