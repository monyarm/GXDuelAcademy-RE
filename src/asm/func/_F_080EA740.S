.file "_F_080EA740.S"
.thumb
F_080EA740:
    push	{r4, r5, r6, r7, lr}
    ldr	r2, =TextState
    add	r1, r2, #0
    add	r1, #44
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r5, #0
    add	r7, r2, #0
    ldr	r6, =VRAM + 0x4B40
.L_loop:
    movs	r0, #2
    ldrb	r1, [r7, #8]
    orr	r0, r1
    strb	r0, [r7, #8]
    movs	r0, #32
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r0, =lesson_titles + 4
    lsl	r4, r5, #2
    add	r4, r4, r0
    ldr	r3, [r4, #0]
    movs	r0, #24
    movs	r1, #3
    movs	r2, #15
    bl	DrawText
    ldr	r3, [r4, #0]
    movs	r0, #24
    movs	r1, #2
    movs	r2, #1
    bl	DrawText
    add	r0, r6, #0
    movs	r1, #0
    bl	CopyTextToBg
    movs	r2, #128
    lsl	r2, r2, #4
    add	r6, r6, r2
    add	r5, #1
    cmp	r5, #10
    ble	.L_loop
    ldr	r1, =TextState
    add	r1, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
