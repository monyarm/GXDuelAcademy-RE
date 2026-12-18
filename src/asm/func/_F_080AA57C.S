.file "_F_080AA57C.S"
.thumb
F_080AA57C:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r1, r0
    ldr	r0, =CardListData
    add	r1, r1, r0
    movs	r2, #0
    ldr	r3, =0x000070BE
    add	r0, r1, r3
    ldrh	r3, [r0, #0]
    b	.L_skip
    .ltorg
.L_loop:
    add	r1, #4
    add	r2, #1
.L_skip:
    cmp	r2, r3
    bge	.L_skip_2
    ldr	r0, [r1, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #21
    cmp	r0, r4
    bne	.L_loop
.L_skip_2:
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    pop	{r4}
    pop	{r1}
    bx	r1
