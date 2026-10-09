.file "_F_0802B8F0.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    add	r6, r4, #0
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_return
.L_skip:
    cmp	r4, #255
    beq	.L_skip_2
    movs	r2, #127
    and	r2, r4
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip_2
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
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_2
    ldrh	r5, [r5, #0]
    lsl	r0, r5, #23
    lsr	r0, r0, #24
    cmp	r0, r6
    beq	.L_skip_2
    add	r0, r6, #0
    bl	F_0800F8EC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    push	{r4, lr}
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    cmp	r4, #255
    beq	.L_skip_3
    movs	r2, #127
    and	r2, r4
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
    bge	.L_skip_3
    add	r0, r1, #0
    add	r0, #59
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_4
.L_skip_3:
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
    push	{r4, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r3, =PlayerDuelData
    movs	r4, #127
    add	r0, r1, #0
    and	r0, r4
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
    add	r2, r2, r3
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_5
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_5
    add	r0, r2, #0
    add	r0, #61
    ldrb	r0, [r0, #0]
    cmp	r0, #1
    blt	.L_skip_5
    cmp	r0, #2
    ble	.L_skip_6
    cmp	r0, #6
    bne	.L_skip_5
.L_skip_6:
    movs	r0, #1
    b	.L_return_3
    .ltorg
.L_skip_5:
    movs	r0, #0
.L_return_3:
    pop	{r4}
    pop	{r1}
    bx	r1
