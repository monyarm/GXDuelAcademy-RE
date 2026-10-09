.file "_F_080DD87C.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    movs	r5, #1
    b	.L_skip
.L_loop:
    lsl	r0, r5, #16
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	F_080DD860
    cmp	r0, r6
    bne	.L_skip_2
    add	r0, r4, #0
    b	.L_return
.L_skip_2:
    add	r5, #1
.L_skip:
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    ble	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
