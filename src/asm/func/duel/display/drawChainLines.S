.file "drawChainLines.S"
.thumb
DrawChainLines:
    push	{r4, r5, r6, lr}
    ldr	r1, =DuelState
    ldr	r2, =DuelState_chain
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    movs	r2, #144
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #24
    lsr	r5, r0, #25
    add	r0, r5, #0
    cmp	r0, #3
    bls	.L_skip
    movs	r5, #3
.L_skip:
    movs	r0, #133
    lsl	r0, r0, #3
    add	r6, r1, r0
    ldrh	r1, [r6, #0]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    bl	F_08081D3C
    movs	r4, #0
    cmp	r4, r5
    bge	.L_return
.L_loop:
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    add	r0, r4, #0
    bl	DrawChainLine
    add	r4, #1
    cmp	r4, r5
    blt	.L_loop
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
