.file "_F_08039300.S"
.thumb
    push	{lr}
    movs	r1, #1
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #36
    cmp	r1, #0
    beq	.L_skip
    ldr	r0, =0x00008024
.L_skip:
    bl	F_080220D4
    movs	r0, #0
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
