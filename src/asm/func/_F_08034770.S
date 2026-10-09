.file "_F_08034770.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    bl	F_08030304
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_08032CE4
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #31
    lsr	r1, r3, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip_2
    lsr	r0, r3, #31
    bl	F_0802D1C0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    bl	F_08031FD0
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #0
    b	.L_return_3
.L_skip_3:
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_08032614
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return_3:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
