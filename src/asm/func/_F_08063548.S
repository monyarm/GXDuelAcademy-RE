.file "_F_08063548.S"
.thumb
F_08063548:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005632
    add	r5, r0, r1
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #17
    lsr	r0, r2, #24
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =UnkRam_02020C20
    movs	r0, #3
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    strb	r0, [r1, #0]
    lsr	r1, r2, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =0xFFFF807F
    and	r0, r3
    orr	r0, r1
    strh	r0, [r5, #0]
.L_skip:
    add	r0, r4, #0
    bl	F_0806A7E4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
