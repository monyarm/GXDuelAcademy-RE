.file "_F_0806FD38.S"
.thumb
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    movs	r3, #1
    neg	r3, r3
    movs	r2, #0
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =ai_special_bank
    add	r4, r3, #0
.L_loop:
    ldrh	r5, [r0, #0]
    cmp	r5, r1
    bne	.L_skip
    add	r3, r2, #0
.L_skip:
    add	r0, #8
    add	r2, #1
    cmp	r3, r4
    bne	.L_skip_2
    cmp	r2, #11
    bls	.L_loop
.L_skip_2:
    add	r0, r3, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
