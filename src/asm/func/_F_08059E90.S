.file "_F_08059E90.S"
.thumb
F_08059E90:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    movs	r3, #0
    ldr	r5, =ritual_table
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #19
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =card_number_to_id
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r4, [r0, #0]
    add	r1, r5, #0
    add	r2, r1, #0
.L_loop:
    ldrh	r5, [r2, #0]
    lsl	r0, r5, #19
    lsr	r0, r0, #19
    cmp	r0, r4
    bne	.L_skip_2
    add	r0, r3, #0
    b	.L_return
    .ltorg
.L_skip_2:
    add	r1, #4
    add	r2, #4
    add	r3, #1
    ldrh	r5, [r1, #0]
    lsl	r0, r5, #19
    cmp	r0, #0
    bne	.L_loop
.L_skip:
    movs	r0, #1
    neg	r0, r0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
