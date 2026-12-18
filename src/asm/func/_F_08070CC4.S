.file "_F_08070CC4.S"
.thumb
F_08070CC4:
    push	{r4, lr}
    sub	sp, #256
    add	r2, r1, #0
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x0000566A
    add	r4, r0, r1
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
    movs	r1, #1
    bl	F_08026AC0
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #0
.L_skip_2:
    add	sp, #256
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
