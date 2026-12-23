.file "_F_080B7FE8.S"
.thumb
F_080B7FE8:
    push	{r4, r5, lr}
    bl	F_080B7F48
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =CurrentDeckScreen
    ldrh	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #3
    b	.L_skip_3
    .ltorg
.L_skip_2:
    sub	r0, #1
.L_skip_3:
    strh	r0, [r1, #0]
.L_skip:
    ldr	r2, =SysState
    movs	r4, #164
    lsl	r4, r4, #1
    add	r1, r2, r4
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    add	r3, r2, #0
    ldr	r2, =CurrentDeckScreen
    cmp	r0, #0
    beq	.L_skip_4
    ldrh	r0, [r2, #0]
    cmp	r0, #3
    bne	.L_skip_5
    movs	r0, #0
    b	.L_skip_6
    .ltorg
.L_skip_5:
    add	r0, #1
.L_skip_6:
    strh	r0, [r2, #0]
.L_skip_4:
    ldr	r0, =deck_screen_records
    ldrh	r5, [r2, #0]
    lsl	r1, r5, #3
    add	r1, r1, r5
    lsl	r1, r1, #3
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    add	r4, r0, #0
    cmp	r1, #0
    beq	.L_skip_7
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    ldrb	r0, [r2, #2]
    cmp	r0, #0
    beq	.L_skip_8
    sub	r0, #1
    strb	r0, [r2, #2]
.L_skip_8:
    movs	r5, #164
    lsl	r5, r5, #1
    add	r1, r3, r5
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldrb	r1, [r2, #2]
    ldrh	r5, [r2, #0]
    lsl	r0, r5, #3
    add	r0, r0, r5
    lsl	r0, r0, #3
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_7
    add	r0, r1, #1
    strb	r0, [r2, #2]
.L_skip_7:
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldrh	r1, [r2, #0]
    lsl	r0, r1, #3
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r1, r4, #0
    add	r1, #68
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_10
    movs	r4, #249
    lsl	r4, r4, #1
    add	r2, r3, r4
    ldr	r0, =0xFFFFC03F
    ldrh	r5, [r2, #0]
    and	r0, r5
    sub	r4, #114
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_9:
    movs	r5, #164
    lsl	r5, r5, #1
    add	r1, r3, r5
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_10
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
