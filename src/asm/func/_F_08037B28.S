.file "_F_08037B28.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    movs	r3, #0
    ldr	r4, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #31
    ldr	r0, =0x00005610
    add	r7, r4, r0
    ldr	r6, =card_number_to_id
.L_loop:
    lsr	r1, r5, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r3, r0
    add	r0, r0, r7
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r4
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r6
    ldrh	r1, [r0, #0]
    ldr	r0, =0x0000185A
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    blt	.L_skip
    add	r0, #95
    cmp	r1, r0
    bgt	.L_skip
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip
.L_skip_2:
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldr	r0, [r5, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #9
    cmp	r0, r1
    bne	.L_skip_3
    ldrb	r2, [r5, #4]
    movs	r6, #128
    ldrh	r0, [r5, #4]
    lsr	r1, r0, #15
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip_3
    add	r0, r2, #0
    movs	r1, #5
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r4, =PlayerDuelData
    ldrh	r2, [r5, #4]
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r6, r2
    lsr	r2, r6, #7
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #13
    bne	.L_skip_3
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    add	r2, r0, #0
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #9
    cmp	r0, r1
    bne	.L_skip_4
    movs	r0, #30
    ldrb	r2, [r2, #1]
    and	r0, r2
    cmp	r0, #8
    bne	.L_skip_4
    movs	r0, #1
    b	.L_return_3
.L_skip_4:
    movs	r0, #0
.L_return_3:
    bx	lr
