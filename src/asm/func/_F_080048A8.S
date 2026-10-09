.file "_F_080048A8.S"
.thumb
    push	{r4, r5, lr}
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00005634
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #9
    lsr	r0, r0, #24
    add	r3, r1, #0
    cmp	r0, #0
    .hword 0xD141   @ bne.n	0x8004940
    ldr	r0, =0x03000040
    ldr	r4, =0x0000020A
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    cmp	r0, #80
    beq	.L_skip_2
    cmp	r0, #80
    bgt	.L_skip_3
    cmp	r0, #65
    beq	.L_skip_2
    .hword 0xE036   @ b.n	0x8004940
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #129
    beq	.L_skip_4
    .hword 0xE02A   @ b.n	0x8004940
.L_skip_2:
    ldr	r2, =0x02019F00
    movs	r0, #63
    ldrb	r5, [r2, #31]
    and	r0, r5
    strb	r0, [r2, #31]
    add	r1, r2, #0
    add	r1, #32
    movs	r0, #4
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r5, [r2, #0]
    and	r0, r5
    movs	r1, #9
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =0x00005634
    add	r3, r3, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    .hword 0xF003
    .hword 0xF85A, 0x4B08   @ ldr.w	r4, [sl], #8
    ldr	r4, =BaseMemoryAddr
    ldrb	r1, [r4, #0]
    lsr	r2, r1, #7
    movs	r0, #2
    neg	r0, r0
    ldrb	r5, [r3, #1]
    and	r0, r5
    orr	r0, r2
    strb	r0, [r3, #1]
    movs	r0, #128
    orr	r1, r0
    strb	r1, [r4, #0]
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    add	r2, pc, #192
    lsl	r0, r0, #8
    .ltorg
