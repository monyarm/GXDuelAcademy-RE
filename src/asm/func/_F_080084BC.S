.file "_F_080084BC.S"
.thumb
F_080084BC:
    push	{lr}
    bl	F_080083A4
    bl	FadeOutChainBanner
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldr	r1, =DuelState
    movs	r0, #133
    lsl	r0, r0, #3
    add	r1, r1, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r1, =DuelFieldState
    ldr	r0, =0x0000FFBF
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
    movs	r0, #1
    bx	lr
    .ltorg
