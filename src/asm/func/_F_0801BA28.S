.file "_F_0801BA28.S"
.thumb
F_0801BA28:
    push	{r4, lr}
    ldr	r4, =UnkRam_020214E0
    ldrh	r2, [r4, #2]
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #127
    and	r1, r2
    ldrh	r2, [r4, #4]
    bl	ClearCardFlag
    movs	r0, #145
    lsl	r0, r0, #4
    add	r4, r4, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
