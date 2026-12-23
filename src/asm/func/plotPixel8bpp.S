.file "plotPixel8bpp.S"
.thumb
PlotPixel8bpp:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    lsl	r5, r3, #16
    lsr	r5, r5, #16
    lsr	r3, r3, #16
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    lsl	r4, r0, #13
    lsr	r4, r4, #16
    lsl	r6, r1, #13
    lsr	r6, r6, #16
    movs	r7, #7
    mov	r8, r7
    mov	r7, r8
    and	r0, r7
    lsl	r0, r0, #16
    and	r1, r7
    lsl	r4, r4, #1
    add	r5, r5, r4
    mul	r3, r6
    lsl	r3, r3, #1
    add	r5, r5, r3
    lsl	r5, r5, #5
    ldr	r3, =VRAM + 0x4000
    add	r5, r5, r3
    lsr	r3, r0, #18
    lsl	r3, r3, #2
    add	r5, r5, r3
    lsl	r1, r1, #3
    add	r5, r5, r1
    ldr	r3, [r5, #0]
    mov	r1, sp
    strb	r3, [r1, #0]
    mov	r4, sp
    lsl	r1, r3, #16
    lsr	r1, r1, #24
    strb	r1, [r4, #1]
    mov	r1, sp
    lsr	r3, r3, #16
    strb	r3, [r1, #2]
    lsr	r3, r3, #8
    strb	r3, [r1, #3]
    movs	r1, #192
    lsl	r1, r1, #10
    and	r1, r0
    lsr	r1, r1, #16
    mov	r7, sp
    add	r0, r7, r1
    strb	r2, [r0, #0]
    mov	r2, sp
    mov	r0, sp
    ldrb	r1, [r0, #1]
    lsl	r1, r1, #8
    ldrb	r2, [r2, #0]
    orr	r1, r2
    ldrb	r2, [r0, #2]
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #8
    orr	r2, r0
    lsl	r2, r2, #16
    orr	r1, r2
    str	r1, [r5, #0]
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
