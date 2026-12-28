.file "drawPuzzlePlateNumber.S"
.thumb
DrawPuzzlePlateNumber:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    movs	r2, #128
    lsl	r2, r2, #9
    add	r1, r0, r2
    lsr	r5, r1, #16
    movs	r2, #192
    lsl	r2, r2, #10
    and	r2, r0
    lsr	r2, r2, #16
    lsr	r0, r0, #18
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #6
    lsl	r0, r2, #3
    sub	r0, r0, r2
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldr	r1, =VRAM + 0x9C2
    add	r0, r0, r1
    ldr	r2, =0x0000300C
    add	r1, r2, #0
    strh	r1, [r0, #2]
    add	r2, #1
    add	r1, r2, #0
    strh	r1, [r0, #4]
    add	r4, r0, #0
    add	r4, #10
    movs	r6, #2
.L_loop:
    add	r0, r5, #0
    movs	r1, #10
    bl	__umodsi3
    add	r0, #2
    movs	r2, #192
    lsl	r2, r2, #6
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #0]
    add	r0, r5, #0
    movs	r1, #10
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    sub	r4, #2
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
