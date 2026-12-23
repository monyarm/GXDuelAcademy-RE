.file "_F_080A96A0.S"
.thumb
F_080A96A0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    movs	r0, #0
    mov	r9, r0
    ldr	r6, =keyboard_en
    movs	r2, #2
    mov	r8, r2
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #27
    movs	r1, #9
    bl	InitTextCanvas
    movs	r7, #0
    b	.L_skip
    .ltorg
.L_loop_2:
    movs	r0, #16
    add	r8, r0
    add	r7, #1
.L_skip:
    cmp	r7, #3
    bgt	.L_skip_2
    movs	r5, #1
    movs	r4, #0
    ldrb	r1, [r6, #0]
    add	r6, #1
    cmp	r1, #255
    beq	.L_skip_2
.L_loop:
    movs	r0, #0
    add	r2, r5, #0
    mov	r3, r8
    bl	F_080A9C7C
    add	r5, #8
    add	r4, #1
    cmp	r4, #25
    bgt	.L_skip_3
    ldrb	r1, [r6, #0]
    add	r6, #1
    cmp	r1, #255
    bne	.L_loop
    movs	r2, #1
    mov	r9, r2
.L_skip_3:
    mov	r0, r9
    cmp	r0, #0
    beq	.L_loop_2
.L_skip_2:
    ldr	r0, =VRAM + 0x83A0
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r1, =VRAM + 0x1184
    movs	r0, #29
    movs	r7, #0
.L_loop_4:
    add	r5, r7, #1
    add	r3, r1, #0
    add	r3, #64
    add	r2, r1, #0
    movs	r4, #26
.L_loop_3:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_3
    add	r1, r3, #0
    add	r7, r5, #0
    cmp	r7, #8
    ble	.L_loop_4
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
