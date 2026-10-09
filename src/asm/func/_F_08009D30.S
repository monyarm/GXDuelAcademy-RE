.file "_F_08009D30.S"
.thumb
    push	{lr}
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .ltorg
