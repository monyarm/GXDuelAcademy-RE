.file "_F_080A8820.S"
.thumb
F_080A8820:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    ldr	r6, =ScreenWork + 0x4
    add	r0, r6, #0
    movs	r1, #8
    bl	FastClearMemory
    movs	r5, #0
    ldrb	r1, [r4, #0]
    cmp	r1, #0
    beq	.L_skip
    add	r2, r6, #0
.L_loop:
    add	r0, r5, r2
    strb	r1, [r0, #0]
    add	r4, #1
    add	r5, #1
    cmp	r5, #7
    bgt	.L_skip
    ldrb	r1, [r4, #0]
    cmp	r1, #0
    bne	.L_loop
.L_skip:
    ldr	r4, =ScreenWork
    ldrb	r0, [r4, #11]
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r4, #0]
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #21
    lsr	r1, r1, #28
    lsl	r1, r1, #3
    movs	r0, #121
    neg	r0, r0
    ldrb	r2, [r4, #1]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #1]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
    movs	r1, #3
    orr	r0, r1
    strb	r0, [r4, #2]
    add	r0, r4, #0
    add	r0, #44
    movs	r1, #3
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_2:
    lsl	r1, r5, #4
    movs	r0, #15
    ldrb	r2, [r4, #2]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #2]
    bl	DrawEnteredName
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
