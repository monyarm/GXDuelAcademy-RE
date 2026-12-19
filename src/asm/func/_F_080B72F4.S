.file "_F_080B72F4.S"
.thumb
F_080B72F4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r5, r0, r2
    movs	r7, #0
    movs	r3, #0
    mov	r8, r3
    mov	r9, r3
    movs	r4, #3
    ldr	r0, =0x0000E189
    add	r2, r2, r0
    movs	r0, #120
    ldrb	r2, [r2, #0]
    and	r0, r2
    cmp	r0, #40
    bne	.L_skip
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r1, #0
    orr	r4, r0
.L_skip:
    ldr	r2, =0x000070C0
    add	r0, r5, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    cmp	r0, #3
    bgt	.L_skip_2
    cmp	r0, #0
    blt	.L_skip_2
    movs	r0, #16
    orr	r4, r0
.L_skip_2:
    movs	r6, #0
    ldr	r2, =0x000070C0
    add	r0, r5, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r3, #150
    lsl	r3, r3, #5
    add	r1, r5, r3
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    cmp	r6, r1
    bge	.L_skip_3
    ldr	r0, =CardListData + 0xE188
    mov	sl, r0
.L_loop:
    mov	r1, sl
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r3, r6, #1
    add	r1, r5, r2
    ldr	r1, [r1, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r1, r2, #4
    sub	r1, r1, r2
    lsl	r1, r1, #5
    add	r3, r3, r1
    ldr	r2, =0x000012E8
    add	r1, r5, r2
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    bl	GetCardListCard
    lsl	r0, r0, #16
    ldr	r1, =card_stats
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_4
    cmp	r0, #22
    beq	.L_skip_5
    add	r7, #1
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r3, #1
    add	r9, r3
    b	.L_skip_6
.L_skip_5:
    movs	r0, #1
    add	r8, r0
.L_skip_6:
    add	r6, #1
    ldr	r2, =0x000070C0
    add	r0, r5, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r3, #150
    lsl	r3, r3, #5
    add	r1, r5, r3
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    cmp	r6, r1
    blt	.L_loop
.L_skip_3:
    cmp	r7, #0
    beq	.L_skip_7
    movs	r0, #4
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
    movs	r0, #8
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
    movs	r0, #32
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
    movs	r0, #64
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
    movs	r1, #128
    lsl	r1, r1, #1
    add	r0, r1, #0
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
.L_skip_7:
    mov	r2, r8
    cmp	r2, #0
    bne	.L_skip_8
    mov	r3, r9
    cmp	r3, #0
    beq	.L_skip_9
.L_skip_8:
    movs	r0, #128
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
.L_skip_9:
    add	r0, r4, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
