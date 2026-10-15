.file "_F_080CAABC.S"
.thumb
    push	{lr}
    bl	F_080CA2F8
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldr	r1, =UnkRam_02019DB0
    ldrb	r0, [r1, #1]
    add	r0, #1
    strb	r0, [r1, #1]
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
