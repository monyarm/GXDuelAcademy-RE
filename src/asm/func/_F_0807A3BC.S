.file "_F_0807A3BC.S"
.thumb
F_0807A3BC:
    push	{r4, lr}
    ldr	r3, =BaseMemoryAddr
    ldr	r0, =UnkRam_0200A220
    ldrb	r1, [r0, #8]
    lsl	r2, r1, #30
    lsr	r2, r2, #27
    movs	r0, #25
    neg	r0, r0
    ldrb	r4, [r3, #0]
    and	r0, r4
    orr	r0, r2
    lsl	r1, r1, #29
    lsr	r1, r1, #31
    lsl	r1, r1, #6
    movs	r2, #65
    neg	r2, r2
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
