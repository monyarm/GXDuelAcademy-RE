.file "_F_080DD684.S"
.thumb
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    movs	r2, #0
    movs	r3, #0
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r4, r0, r1
    ldr	r1, =same_name_cards
.L_loop:
    ldrh	r0, [r4, #0]
    ldrh	r6, [r1, #0]
    cmp	r0, r6
    bne	.L_skip
    cmp	r2, r5
    bne	.L_skip_2
    ldrh	r0, [r1, #2]
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip_2:
    add	r0, r2, #1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
.L_skip:
    add	r1, #4
    add	r3, #1
    cmp	r3, #25
    bls	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
