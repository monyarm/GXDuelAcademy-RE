.file "_F_080ED2DC.S"
.thumb
F_080ED2DC:
    push	{r4, r5, r6, lr}
    movs	r6, #0
    ldr	r5, =UnkRam_03002F10
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrh	r1, [r5, #32]
    sub	r0, r1, r0
    strh	r0, [r5, #32]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip
    movs	r1, #0
.L_skip:
    strh	r1, [r5, #32]
    movs	r0, #32
    ldrsh	r1, [r5, r0]
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    movs	r1, #30
    bl	BiosDiv
    movs	r4, #8
    ldr	r2, =REG_WIN0H
    movs	r1, #240
    strh	r1, [r2, #0]
    ldr	r3, =REG_WIN0V
    add	r2, r0, #0
    add	r2, #36
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    movs	r1, #36
    sub	r1, r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r2, r1
    strh	r2, [r3, #0]
    ldr	r0, =REG_BLDY
    strh	r4, [r0, #0]
    movs	r1, #32
    ldrsh	r0, [r5, r1]
    cmp	r0, #0
    bne	.L_skip_2
    movs	r6, #1
.L_skip_2:
    add	r0, r6, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
