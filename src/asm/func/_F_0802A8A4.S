.file "_F_0802A8A4.S"
.thumb
F_0802A8A4:
    push	{r4, r5, r6, lr}
    lsl	r1, r1, #16
    lsl	r0, r1, #8
    lsr	r5, r0, #24
    lsr	r4, r1, #24
    add	r0, r5, #0
    add	r1, r4, #0
    bl	GetMonsterCardNumber
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    cmp	r4, #4
    ble	.L_skip
    add	r0, r5, #0
    add	r1, r4, #0
    bl	IsMonsterFaceUp
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
