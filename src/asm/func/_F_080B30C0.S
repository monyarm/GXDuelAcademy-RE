.file "_F_080B30C0.S"
.thumb
F_080B30C0:
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, =CardListData
    ldr	r1, =0x0000E189
    add	r0, r0, r1
    movs	r1, #120
    ldrb	r0, [r0, #0]
.L_loop:
    and	r1, r0
    cmp	r1, #8
    beq	.L_skip
    cmp	r1, #24
    bne	.L_return
.L_skip:
    add	r0, r4, #0
    movs	r1, #6
    bl	__modsi3
    add	r4, r0, #0
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #29
    movs	r1, #2
    movs	r2, #1
    movs	r3, #12
    bl	InitTextCanvasClip
    ldr	r0, [r5, #0]
    lsl	r0, r0, #21
    lsr	r1, r0, #21
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bgt	.L_skip_2
    cmp	r1, #0
    beq	.L_skip_2
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1810
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    movs	r0, #4
    movs	r1, #3
    add	r2, r5, #0
    bl	CallFunctionBxR3
.L_skip_2:
    movs	r0, #58
    mul	r0, r4
    lsl	r0, r0, #5
    ldr	r2, =VRAM + 0xD3C0
    add	r0, r0, r2
    movs	r1, #0
    bl	CopyTextToBg
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
