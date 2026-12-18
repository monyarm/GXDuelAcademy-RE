.file "_F_0801240C.S"
.thumb
F_0801240C:
    push	{r4, lr}
    add	r2, r0, #0
    add	r3, r1, #0
    cmp	r2, #0
    beq	.L_skip
    ldr	r0, =card_number_to_id
    ldrh	r4, [r2, #0]
    lsl	r1, r4, #1
    add	r1, r1, r0
    ldr	r0, =CARD_ELEMENTAL_MISTRESS_DORIADO
    ldrb	r2, [r2, #2]
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip_2
    ldr	r1, =card_stats
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsr	r1, r2, #5
    lsr	r0, r0, #29
    cmp	r1, r0
    bne	.L_skip_2
    cmp	r3, #6
    bgt	.L_skip_2
    cmp	r3, #3
    bge	.L_skip_3
.L_skip_2:
    lsr	r0, r2, #5
    cmp	r0, r3
    bne	.L_skip
.L_skip_3:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
