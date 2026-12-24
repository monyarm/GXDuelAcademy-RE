.file "_F_080DA870.S"
.thumb
F_080DA870:
    push	{r4, r5, r6, lr}
    ldr	r5, =EndingScreen
    ldrh	r0, [r5, #14]
    movs	r1, #96
    bl	__umodsi3
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_return
    movs	r0, #30
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r4, =TextState
    add	r4, #44
    movs	r0, #1
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r6, #7
    add	r1, r6, #0
    ldrb	r0, [r5, #13]
    and	r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, #1
    lsl	r0, r0, #5
    ldr	r1, =VRAM + 0x8000
    add	r0, r0, r1
    movs	r1, #0
    bl	CopyTextToBg
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    ldrb	r1, [r5, #12]
    add	r2, r1, #0
    add	r2, #20
    add	r0, r2, #0
    asr	r0, r0, #5
    lsl	r0, r0, #5
    sub	r2, r2, r0
    add	r1, r6, #0
    ldrb	r0, [r5, #13]
    and	r1, r0
    add	r0, r2, #0
    movs	r2, #0
    bl	DrawEndingTextRow
    ldrb	r0, [r5, #13]
    add	r0, #1
    strb	r0, [r5, #13]
    ldrb	r0, [r5, #12]
    add	r0, #3
    strb	r0, [r5, #12]
    ldrb	r0, [r5, #16]
    add	r0, #1
    strb	r0, [r5, #16]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
