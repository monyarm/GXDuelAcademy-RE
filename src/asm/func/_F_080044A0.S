.file "_F_080044A0.S"
.thumb
F_080044A0:
    push	{r4, r5, r6, lr}
    add	r3, r0, #0
    add	r5, r1, #0
    ldr	r0, =SysState
    movs	r1, #232
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    cmp	r4, #0
    beq	.L_return
    ldrb	r6, [r4, #3]
    lsr	r2, r6, #6
    lsl	r2, r2, #2
    ldr	r0, =REG_BG0HOFS
    add	r2, r2, r0
    ldrh	r0, [r4, #14]
    lsl	r1, r0, #2
    ldrh	r6, [r4, #38]
    lsl	r0, r6, #16
    asr	r0, r0, #24
    add	r0, r0, r3
    sub	r1, r1, r0
    strh	r1, [r2, #0]
    ldrb	r0, [r4, #3]
    lsr	r2, r0, #6
    lsl	r2, r2, #2
    ldr	r0, =REG_BG0VOFS
    add	r2, r2, r0
    ldrh	r3, [r4, #16]
    lsl	r1, r3, #2
    ldrh	r6, [r4, #38]
    lsl	r0, r6, #24
    asr	r0, r0, #24
    add	r0, r0, r5
    sub	r1, r1, r0
    strh	r1, [r2, #0]
    ldrb	r1, [r4, #3]
    lsl	r0, r1, #24
    lsr	r1, r0, #30
    lsl	r1, r1, #1
    ldr	r3, =REG_BG0CNT
    add	r1, r1, r3
    lsr	r0, r0, #30
    lsl	r0, r0, #1
    add	r0, r0, r3
    ldrh	r2, [r0, #0]
    ldr	r0, =0x0000FFFC
    and	r0, r2
    strh	r0, [r1, #0]
    ldrb	r2, [r4, #3]
    lsl	r0, r2, #24
    lsr	r1, r0, #30
    lsl	r1, r1, #1
    add	r1, r1, r3
    lsr	r0, r0, #30
    lsl	r0, r0, #1
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    ldrh	r3, [r4, #0]
    orr	r0, r3
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrb	r4, [r4, #3]
    lsr	r1, r4, #6
    add	r1, #8
    movs	r0, #1
    lsl	r0, r1
    ldrh	r1, [r2, #0]
    orr	r0, r1
    strh	r0, [r2, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
