.file "_F_080DD58C.S"
.thumb
F_080DD58C:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	IsFusionMonster
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_F_G_D
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_3
    movs	r0, #139
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #62
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldr	r0, =0x000011DB
    b	.L_skip_6
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_OJAMA_KING
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_7
    ldr	r0, =0x000015B4
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_MOKEY_MOKEY_KING
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #192
.L_skip_6:
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #5
    b	.L_return
.L_skip_4:
    movs	r0, #3
    b	.L_return
.L_skip_8:
    movs	r0, #2
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
