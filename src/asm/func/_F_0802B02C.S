.file "_F_0802B02C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r5, =PlayerDuelData
    movs	r7, #127
    add	r2, r1, #0
    and	r2, r7
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    movs	r4, #128
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r2, =0x00002B08
    mul	r1, r2
    add	r3, r3, r1
    add	r5, r3, r5
    ldrh	r2, [r5, #36]
    lsl	r1, r2, #17
    lsr	r2, r1, #17
    add	r6, r2, #0
    ldr	r1, [r5, #48]
    lsl	r3, r1, #12
    lsr	r1, r3, #24
    and	r4, r1
    lsl	r4, r4, #16
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r4, r4, #23
    lsr	r0, r0, #31
    cmp	r4, r0
    bne	.L_skip
    lsr	r1, r3, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #15
    bne	.L_skip
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip
    add	r0, r2, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_skip
    add	r0, r5, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #4
    bhi	.L_skip
    ldr	r1, =card_number_to_id
    lsl	r0, r6, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001526
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #32
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #9
    cmp	r1, r0
    blt	.L_skip_3
    b	.L_skip
    .ltorg
.L_skip_2:
    ldr	r0, =0x00001694
    cmp	r1, r0
    bne	.L_skip_3
.L_skip:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    push	{r4, lr}
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    cmp	r0, r2
    beq	.L_skip_4
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r2, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_5
.L_skip_4:
    movs	r0, #0
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #1
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
