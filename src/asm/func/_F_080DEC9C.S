.file "_F_080DEC9C.S"
.thumb
F_080DEC9C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r9, r2
    add	r5, r3, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsl	r1, r1, #16
    lsl	r0, r1, #8
    lsr	r6, r0, #24
    lsr	r1, r1, #24
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_return
    lsl	r7, r1, #8
    ldr	r1, =font_desc_width
    mov	sl, r1
.L_loop:
    lsl	r0, r0, #24
    cmp	r0, #0
    blt	.L_skip
    lsl	r1, r6, #24
    lsr	r1, r1, #24
    orr	r1, r7
    ldrb	r3, [r5, #0]
    mov	r0, r8
    mov	r2, r9
    bl	F_080DEBA4
    ldr	r0, =TextState
    ldrb	r0, [r0, #8]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    ldr	r1, =font_desc_width + 8
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    add	r6, r6, r0
    add	r5, #1
    b	.L_skip_2
    .ltorg
.L_skip:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #8
    ldrb	r1, [r5, #1]
    orr	r0, r1
    lsl	r4, r6, #24
    lsr	r4, r4, #24
    orr	r4, r7
    bl	F_080DE640
    add	r3, r0, #0
    mov	r0, r8
    add	r1, r4, #0
    mov	r2, r9
    bl	F_080DEAA4
    ldr	r0, =TextState
    ldrb	r0, [r0, #8]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, sl
    ldr	r0, [r0, #0]
    add	r6, r6, r0
    add	r5, #2
.L_skip_2:
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    bne	.L_loop
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
