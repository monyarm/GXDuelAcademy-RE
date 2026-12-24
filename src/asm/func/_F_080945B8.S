.file "_F_080945B8.S"
.thumb
F_080945B8:
    push	{r4, r5, r6, lr}
    ldr	r4, =DuelFieldState
    ldrh	r0, [r4, #30]
    bl	DrawSlidingMessage
    add	r5, r4, #0
    add	r5, #96
    ldrb	r1, [r5, #0]
    add	r3, r1, #0
    cmp	r3, #1
    beq	.L_skip
    cmp	r3, #1
    bgt	.L_skip_2
    cmp	r3, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r3, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    ldrh	r0, [r4, #30]
    add	r0, #4
    strh	r0, [r4, #30]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #239
    bls	.L_skip_6
    ldrb	r0, [r5, #0]
    add	r0, #1
    b	.L_skip_7
.L_skip:
    ldr	r2, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    movs	r5, #163
    lsl	r5, r5, #1
    add	r1, r2, r5
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    add	r0, r4, #0
    add	r0, #97
    ldrb	r1, [r0, #0]
    add	r2, r1, #1
    strb	r2, [r0, #0]
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    cmp	r1, #64
    bls	.L_skip_6
.L_skip_8:
    ldr	r0, =DuelFieldState
    add	r0, #96
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldrh	r2, [r4, #30]
    ldrh	r6, [r4, #10]
    lsl	r0, r6, #5
    add	r0, #240
    cmp	r2, r0
    ble	.L_skip_9
    add	r0, r1, #1
.L_skip_7:
    strb	r0, [r5, #0]
.L_skip_6:
    movs	r0, #0
    b	.L_return
.L_skip_9:
    add	r0, r2, #2
    strh	r0, [r4, #30]
    ldr	r0, =SysState
    movs	r5, #163
    lsl	r5, r5, #1
    add	r1, r0, r5
    ldr	r0, =0x00000103
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    add	r0, r2, #0
    add	r0, #8
    strh	r0, [r4, #30]
    ldrh	r0, [r4, #12]
    add	r0, #6
    strh	r0, [r4, #12]
    add	r0, r4, #0
    add	r0, #76
    strb	r3, [r0, #14]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    add	r1, r4, #0
    add	r1, #76
    movs	r0, #1
    strb	r0, [r1, #14]
    b	.L_skip_6
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
