.file "_F_080CE650.S"
.thumb
F_080CE650:
    push	{r4, r5, lr}
    movs	r5, #0
    ldr	r4, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    add	r0, #1
    movs	r1, #3
    bl	F_080E6670
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r0, #3
    add	r0, r0, r4
    ldr	r1, =0x00004F08
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #9
    bne	.L_skip
    movs	r5, #248
    lsl	r5, r5, #1
.L_skip:
    add	r0, r5, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
