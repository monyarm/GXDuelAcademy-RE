.file "drawHexOnMap.S"
.thumb
DrawHexOnMap:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r8, r2
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r1, #16
    lsl	r3, r3, #16
    lsr	r5, r3, #16
    ldr	r2, =font_desc_width
    ldr	r0, =TextState
    ldrb	r0, [r0, #8]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r2, #8
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    mov	r9, r0
    lsl	r0, r1, #8
    lsr	r4, r0, #24
    lsr	r1, r1, #24
    lsl	r6, r1, #8
.L_loop:
    movs	r3, #15
    and	r3, r5
    cmp	r3, #9
    bgt	.L_skip
    lsl	r1, r4, #24
    lsr	r1, r1, #24
    orr	r1, r6
    add	r3, #48
    add	r0, r7, #0
    mov	r2, r8
    bl	F_080DEBA4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r1, r4, #24
    lsr	r1, r1, #24
    orr	r1, r6
    add	r3, #55
    add	r0, r7, #0
    mov	r2, r8
    bl	F_080DEBA4
.L_skip_2:
    mov	r0, r9
    sub	r4, r4, r0
    lsr	r5, r5, #4
    cmp	r5, #0
    bne	.L_loop
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
    movs	r0, #7
.L_loop_2:
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop_2
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
