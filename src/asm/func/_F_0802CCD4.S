.file "_F_0802CCD4.S"
.thumb
    push	{r4, r5, r6, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r5, =PlayerDuelData
    movs	r6, #127
    add	r2, r1, #0
    and	r2, r6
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
    add	r3, r3, r5
    ldr	r1, [r3, #48]
    lsl	r2, r1, #12
    lsr	r1, r2, #24
    and	r4, r1
    lsl	r4, r4, #16
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r4, r4, #23
    lsr	r0, r0, #31
    cmp	r4, r0
    beq	.L_skip
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip
    lsr	r0, r2, #24
    add	r1, r6, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_2
    cmp	r1, #5
    bgt	.L_skip_3
    cmp	r1, #0
    beq	.L_skip_2
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r1, #10
    bne	.L_skip
.L_skip_2:
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    push	{r4, r5, r6, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r5, =PlayerDuelData
    movs	r6, #127
    add	r2, r1, #0
    and	r2, r6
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
    add	r3, r3, r5
    ldr	r1, [r3, #48]
    lsl	r2, r1, #12
    lsr	r1, r2, #24
    and	r4, r1
    lsl	r4, r4, #16
    lsr	r4, r4, #23
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	r4, r0
    bne	.L_skip_4
    lsr	r1, r2, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    add	r0, r3, #0
    add	r0, #51
    ldrb	r3, [r0, #0]
    lsl	r0, r3, #26
    cmp	r0, #0
    blt	.L_skip_4
    lsl	r0, r3, #27
    lsr	r0, r0, #31
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
