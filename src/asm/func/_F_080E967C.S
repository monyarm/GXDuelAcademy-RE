.file "_F_080E967C.S"
.thumb
F_080E967C:
    push	{r4, r5, lr}
    ldr	r5, =TimedDuelScreen
    add	r0, r5, #0
    movs	r1, #116
    bl	FastClearMemory
    bl	F_080E95CC
    bl	F_080E9654
    movs	r1, #15
    and	r1, r0
    movs	r4, #16
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r2, [r5, #22]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #22]
    bl	F_080E9768
    movs	r0, #4
    bl	F_080E6DAC
    bl	F_080EB160
    bl	F_080EA7DC
    movs	r0, #136
    lsl	r0, r0, #1
    bl	F_080EA6E4
    ldrb	r0, [r5, #23]
    and	r4, r0
    movs	r0, #5
    orr	r4, r0
    strb	r4, [r5, #23]
    movs	r0, #1
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
