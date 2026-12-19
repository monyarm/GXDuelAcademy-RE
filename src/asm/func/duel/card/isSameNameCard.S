.file "isSameNameCard.S"
.thumb
IsSameNameCard:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    cmp	r3, r2
    bne	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip:
    ldr	r0, =card_number_to_id
    lsl	r1, r3, #1
    lsl	r2, r2, #1
    add	r1, r1, r0
    ldr	r3, =same_name_cards
    mov	ip, r3
    ldrh	r5, [r1, #0]
    add	r2, r2, r0
    add	r4, r2, #0
.L_loop_2:
    ldrh	r0, [r3, #0]
    cmp	r5, r0
    bne	.L_skip_2
    ldrh	r6, [r4, #0]
    ldrh	r7, [r3, #2]
    cmp	r6, r7
    beq	.L_loop
.L_skip_2:
    ldrh	r6, [r2, #0]
    cmp	r6, r0
    bne	.L_skip_3
    ldrh	r7, [r1, #0]
    ldrh	r0, [r3, #2]
    cmp	r7, r0
    beq	.L_loop
.L_skip_3:
    add	r3, #4
    mov	r0, ip
    add	r0, #100
    cmp	r3, r0
    bls	.L_loop_2
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
