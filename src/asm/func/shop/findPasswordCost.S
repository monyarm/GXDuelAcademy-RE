.file "findPasswordCost.S"
.thumb
FindPasswordCost:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r3, [r0, #0]
    movs	r5, #0
    movs	r4, #74
    ldr	r6, =password_costs
    add	r7, r6, #0
.L_loop:
    add	r0, r5, r4
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r2, r0, #1
    lsl	r0, r2, #3
    add	r0, r0, r6
    ldrh	r1, [r0, #2]
    cmp	r1, r3
    bne	.L_skip
    add	r0, r2, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r0, r5, #3
    add	r0, r0, r7
    ldrh	r0, [r0, #2]
    cmp	r0, r3
    bne	.L_skip_2
    add	r0, r5, #0
    b	.L_return
.L_skip_2:
    lsl	r0, r4, #3
    add	r0, r0, r6
    ldrh	r0, [r0, #2]
    cmp	r0, r3
    bne	.L_skip_3
    add	r0, r4, #0
    b	.L_return
.L_skip_3:
    cmp	r5, r4
    bne	.L_skip_4
    movs	r0, #1
    neg	r0, r0
    b	.L_return
.L_skip_4:
    cmp	r3, r1
    ble	.L_skip_5
    add	r5, r2, #0
.L_skip_5:
    cmp	r3, r1
    bge	.L_skip_6
    add	r4, r2, #0
.L_skip_6:
    add	r0, r5, r4
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    cmp	r0, r2
    bne	.L_loop
    add	r5, r4, #0
    b	.L_loop
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
