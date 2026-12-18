.file "_F_080A4398.S"
.thumb
F_080A4398:
    push	{r4, r5, r6, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    ldrh	r0, [r4, #34]
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =0x00000544
    add	r1, r4, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
.L_skip:
    ldr	r3, =0x000004D4
    add	r0, r4, r3
    ldr	r1, [r0, #0]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r0, r2, #0
    ldrh	r3, [r1, #12]
    orr	r0, r3
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, =0x000004D4
    add	r0, r4, r1
    ldr	r1, [r0, #0]
    ldr	r0, =0x0000FCFF
    ldrh	r2, [r1, #12]
    and	r0, r2
.L_skip_3:
    strh	r0, [r1, #12]
    ldrh	r0, [r4, #34]
    movs	r3, #152
    lsl	r3, r3, #2
    add	r1, r4, r3
    ldrh	r1, [r1, #0]
    sub	r1, #1
    cmp	r0, r1
    beq	.L_skip_4
    ldr	r0, =0x00000544
    add	r1, r4, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
.L_skip_4:
    movs	r1, #155
    lsl	r1, r1, #3
    add	r0, r4, r1
    ldr	r1, [r0, #0]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r0, r2, #0
    ldrh	r3, [r1, #12]
    orr	r0, r3
    b	.L_skip_6
    .ltorg
.L_skip_5:
    movs	r1, #155
    lsl	r1, r1, #3
    add	r0, r4, r1
    ldr	r1, [r0, #0]
    ldr	r0, =0x0000FCFF
    ldrh	r2, [r1, #12]
    and	r0, r2
.L_skip_6:
    strh	r0, [r1, #12]
    movs	r3, #154
    lsl	r3, r3, #3
    add	r1, r4, r3
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    movs	r5, #0
    movs	r6, #8
.L_loop:
    movs	r1, #154
    lsl	r1, r1, #3
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #3
    ldr	r2, =0x000004D2
    add	r1, r4, r2
    ldrh	r1, [r1, #0]
    bl	BiosDiv
    add	r2, r0, #0
    cmp	r5, #0
    bne	.L_skip_7
    neg	r2, r2
.L_skip_7:
    lsl	r1, r5, #2
    ldr	r3, =0x000004D4
    add	r0, r4, r3
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    add	r0, r6, r2
    strh	r0, [r1, #0]
    add	r6, #224
    add	r5, #1
    cmp	r5, #1
    bls	.L_loop
    movs	r0, #154
    lsl	r0, r0, #3
    add	r1, r4, r0
    ldr	r2, =0x000004D2
    add	r0, r4, r2
    ldrh	r3, [r1, #0]
    ldrh	r0, [r0, #0]
    cmp	r3, r0
    bcc	.L_return
    movs	r0, #0
    strh	r0, [r1, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
