.file "_F_080C388C.S"
.thumb
F_080C388C:
    push	{r4, r5, lr}
    ldr	r4, =UnkRam_02019D50
    ldr	r5, =BaseMemoryAddr
    ldrb	r3, [r5, #0]
    movs	r1, #24
    and	r1, r3
    movs	r0, #25
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    movs	r1, #32
    and	r1, r3
    movs	r2, #33
    neg	r2, r2
    and	r0, r2
    orr	r0, r1
    movs	r1, #64
    and	r1, r3
    sub	r2, #32
    and	r0, r2
    orr	r0, r1
    lsr	r3, r3, #7
    lsl	r3, r3, #7
    movs	r1, #127
    and	r0, r1
    orr	r0, r3
    strb	r0, [r4, #0]
    ldrb	r5, [r5, #1]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r4, #1]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #1]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
