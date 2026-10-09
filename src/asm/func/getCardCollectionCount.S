.file "getCardCollectionCount.S"
.thumb
GetCardCollectionCount:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    movs	r3, #0
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =BaseMemoryAddr
    add	r1, r0, #0
.L_loop:
    ldrh	r5, [r2, #4]
    lsr	r0, r5, #3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r4, #0
    bne	.L_skip_2
    cmp	r0, #0
    ble	.L_skip_2
    movs	r0, #1
.L_skip_2:
    add	r3, r3, r0
    add	r2, #12
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop
.L_skip:
    add	r0, r3, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
