.file "_F_0800BF38.S"
.thumb
F_0800BF38:
    push	{lr}
    ldr	r0, =DuelSettings
    movs	r1, #4
    bl	FastClearMemory
    ldr	r1, =DuelState
    movs	r0, #135
    lsl	r0, r0, #3
    add	r1, r1, r0
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    bl	F_0809BA5C
    pop	{r0}
    bx	r0
    .ltorg
