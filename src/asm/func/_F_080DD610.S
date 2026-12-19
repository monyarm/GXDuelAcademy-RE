.file "_F_080DD610.S"
.thumb
F_080DD610:
    push	{r4, lr}
    lsl	r0, r0, #16
    movs	r3, #0
    movs	r2, #0
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r4, [r0, #0]
    ldr	r1, =same_name_cards
.L_loop:
    ldrh	r0, [r1, #0]
    cmp	r4, r0
    bne	.L_skip
    add	r0, r3, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
.L_skip:
    add	r1, #4
    add	r2, #1
    cmp	r2, #25
    bls	.L_loop
    add	r0, r3, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    push	{r4, lr}
    lsl	r0, r0, #16
    movs	r2, #0
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r1, =same_name_cards
.L_loop_2:
    ldrh	r3, [r0, #0]
    ldrh	r4, [r1, #0]
    cmp	r3, r4
    bne	.L_skip_2
    ldrh	r0, [r1, #2]
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r1, #4
    add	r2, #1
    cmp	r2, #25
    bls	.L_loop_2
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
