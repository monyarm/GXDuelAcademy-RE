.file "_F_080CE694.S"
.thumb
F_080CE694:
    push	{r4, r5, r6, r7, lr}
    movs	r4, #0
    movs	r5, #0
    movs	r6, #0
    movs	r1, #248
    lsl	r1, r1, #1
    cmp	r0, r1
    bne	.L_skip
    movs	r4, #3
    movs	r5, #35
    movs	r6, #2
.L_skip:
    cmp	r4, #0
    bne	.L_skip_2
    movs	r0, #0
    b	.L_return
.L_skip_2:
    ldr	r3, =SysState
    ldr	r0, =SysState_unk_222_0
    add	r2, r3, r0
    movs	r0, #64
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    lsl	r4, r4, #7
    ldr	r1, =0xFFFF807F
    add	r0, r1, #0
    ldrh	r7, [r2, #0]
    and	r0, r7
    orr	r0, r4
    strh	r0, [r2, #0]
    movs	r0, #137
    lsl	r0, r0, #2
    add	r3, r3, r0
    lsl	r0, r5, #7
    ldrh	r2, [r3, #0]
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #0]
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    lsl	r1, r1, #15
    ldr	r0, [r3, #0]
    ldr	r2, =0xFF807FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
