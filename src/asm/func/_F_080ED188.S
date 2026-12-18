.file "_F_080ED188.S"
.thumb
F_080ED188:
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
    movs	r3, #32
    ldrsh	r1, [r5, r3]
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #4
    movs	r1, #30
    bl	BiosDiv
    movs	r4, #240
    sub	r4, r4, r0
    movs	r1, #32
    ldrsh	r0, [r5, r1]
    lsl	r0, r0, #3
    movs	r1, #30
    bl	BiosDiv
    movs	r2, #8
    sub	r2, r2, r0
    ldr	r0, =REG_WIN0H
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    strh	r4, [r0, #0]
    ldr	r1, =REG_WIN0V
    ldr	r3, =0x00001830
    add	r0, r3, #0
    strh	r0, [r1, #0]
    ldr	r0, =REG_BLDY
    strh	r2, [r0, #0]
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
    .ltorg
