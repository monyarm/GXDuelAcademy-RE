.file "_F_0807A378.S"
.thumb
F_0807A378:
    push	{r4, r5, lr}
    ldr	r4, =UnkRam_0200A220
    ldr	r5, =BaseMemoryAddr
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #30
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r4, #8]
    and	r0, r3
    orr	r0, r1
    movs	r3, #25
    neg	r3, r3
    and	r3, r2
    lsl	r1, r3, #25
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    movs	r2, #5
    neg	r2, r2
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #8]
    movs	r0, #65
    neg	r0, r0
    and	r0, r3
    strb	r0, [r5, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
