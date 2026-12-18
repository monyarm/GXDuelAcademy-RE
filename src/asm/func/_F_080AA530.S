.file "_F_080AA530.S"
.thumb
F_080AA530:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r1, r0
    ldr	r0, =CardListData
    add	r1, r1, r0
    movs	r3, #0
    ldr	r2, =0x000070BE
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    cmp	r3, r0
    bge	.L_skip
    add	r4, r0, #0
.L_loop:
    ldr	r2, [r1, #0]
    lsl	r0, r2, #21
    lsr	r0, r0, #21
    cmp	r0, r5
    bne	.L_skip_2
    lsl	r0, r2, #13
    lsr	r0, r0, #24
    b	.L_return
    .ltorg
.L_skip_2:
    add	r1, #4
    add	r3, #1
    cmp	r3, r4
    blt	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
