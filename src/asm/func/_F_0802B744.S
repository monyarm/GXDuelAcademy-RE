.file "_F_0802B744.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r3, =PlayerDuelData
    movs	r6, #127
    add	r0, r1, #0
    and	r0, r6
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r4, #128
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r0, =0x00002B08
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip
    ldr	r0, [r2, #48]
    lsl	r3, r0, #12
    lsr	r0, r3, #24
    add	r1, r4, #0
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldrb	r5, [r5, #0]
    lsl	r2, r5, #31
    lsr	r2, r2, #31
    movs	r0, #1
    sub	r0, r0, r2
    cmp	r1, r0
    bne	.L_skip
    lsr	r1, r3, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    push	{r4, r5, r6, lr}
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    add	r6, r4, #0
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #8
    bgt	.L_skip_3
    cmp	r0, #6
    blt	.L_skip_3
    cmp	r4, #255
    beq	.L_skip_4
    movs	r5, #127
    add	r2, r4, #0
    and	r2, r5
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip_4
    ldr	r3, =PlayerDuelData
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r5, #0
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_5
    cmp	r1, #5
    bne	.L_skip_4
.L_skip_5:
    add	r0, r6, #0
    bl	F_0800F8EC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
    b	.L_return_2
.L_skip_3:
    movs	r0, #1
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    push	{r4, r5, r6, lr}
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    add	r5, r4, #0
    cmp	r4, #255
    beq	.L_skip_6
    movs	r6, #127
    add	r2, r4, #0
    and	r2, r6
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip_6
    ldr	r3, =PlayerDuelData
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r6, #0
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_7
    cmp	r1, #5
    bne	.L_skip_6
.L_skip_7:
    add	r0, r5, #0
    bl	F_0800F8EC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_3
    .ltorg
.L_skip_6:
    movs	r0, #0
.L_return_3:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    push	{r4, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r1, #0
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r4
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_8
    movs	r0, #0
    b	.L_return_4
    .ltorg
.L_skip_8:
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #31
.L_return_4:
    pop	{r4}
    pop	{r1}
    bx	r1
