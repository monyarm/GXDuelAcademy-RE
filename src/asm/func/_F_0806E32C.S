.file "_F_0806E32C.S"
.thumb
F_0806E32C:
    push	{r4, r5, r6, lr}
    add	r3, r1, #0
    lsl	r0, r0, #16
    movs	r4, #1
    neg	r4, r4
    movs	r2, #0
    ldr	r5, =ai_group_dragon_cannon_materials
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r0, r5, #0
.L_loop:
    ldrh	r6, [r0, #0]
    cmp	r6, r1
    bne	.L_skip
    add	r4, r2, #0
.L_skip:
    add	r0, #8
    add	r2, #1
    cmp	r2, #3
    bls	.L_loop
    movs	r0, #1
    neg	r0, r0
    cmp	r4, r0
    beq	.L_skip_2
    cmp	r3, #1
    beq	.L_skip_3
    cmp	r3, #1
    bgt	.L_skip_4
    cmp	r3, #0
    beq	.L_skip_5
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r3, #2
    beq	.L_skip_6
    b	.L_skip_2
.L_skip_5:
    lsl	r0, r4, #3
    add	r0, r0, r5
    ldrh	r0, [r0, #2]
    b	.L_return
.L_skip_3:
    lsl	r0, r4, #3
    add	r0, r0, r5
    ldrh	r0, [r0, #4]
    b	.L_return
.L_skip_6:
    lsl	r0, r4, #3
    add	r0, r0, r5
    ldrh	r0, [r0, #6]
    b	.L_return
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
