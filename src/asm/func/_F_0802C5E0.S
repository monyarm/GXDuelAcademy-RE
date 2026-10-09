.file "_F_0802C5E0.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #30
    ldrb	r3, [r2, #1]
    and	r0, r3
    cmp	r0, #12
    bne	.L_skip
    ldrh	r3, [r2, #0]
    lsl	r0, r3, #23
    lsr	r0, r0, #24
    cmp	r1, r0
    beq	.L_skip
    add	r0, r2, #0
    bl	F_0802A670
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r2, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r6, r1, #0
    movs	r5, #127
    and	r5, r6
    add	r0, r5, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip_2
    add	r0, r2, #0
    add	r1, r6, #0
    bl	F_08029450
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r4, =card_stats
    ldr	r3, =PlayerDuelData
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #4
    bne	.L_skip_2
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    push	{r4, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r4, r1, #0
    cmp	r1, #255
    beq	.L_skip_3
    movs	r2, #127
    and	r2, r1
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip_3
    ldr	r3, =PlayerDuelData
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r4, r0
    lsl	r0, r4, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r3
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    cmp	r0, #5
    bne	.L_skip_3
    ldr	r4, =card_stats
    ldrh	r0, [r2, #36]
    lsl	r3, r0, #17
    lsr	r0, r3, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_3
    lsr	r0, r3, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #4
    bne	.L_skip_3
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #31
    b	.L_return_3
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_3:
    pop	{r4}
    pop	{r1}
    bx	r1
