.file "_F_080C7FD4.S"
.thumb
    push	{r4, lr}
    ldr	r4, =UnkRam_02019D70
    ldrb	r0, [r4, #1]
    cmp	r0, #0
    beq	.L_skip
    bl	F_080C6EF8
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
    bl	F_080C7AA4
    ldrb	r0, [r4, #1]
    add	r0, #1
    strb	r0, [r4, #1]
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
