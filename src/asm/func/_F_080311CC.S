.file "_F_080311CC.S"
.thumb
F_080311CC:
    push	{r4, r5, r6, lr}
    sub	sp, #24
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r5, sp
    movs	r4, #1
    and	r0, r4
    movs	r4, #2
    neg	r4, r4
    ldrb	r6, [r5, #0]
    and	r4, r6
    orr	r4, r0
    strb	r4, [r5, #0]
    mov	r4, sp
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r5, [r4, #0]
    and	r0, r5
    orr	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #63
    and	r2, r0
    lsl	r2, r2, #13
    ldr	r0, [sp, #0]
    ldr	r1, =0xFFF81FFF
    and	r0, r1
    orr	r0, r2
    str	r0, [sp, #0]
    mov	r2, sp
    movs	r0, #15
    and	r3, r0
    lsl	r3, r3, #1
    ldrb	r1, [r2, #1]
    movs	r0, #31
    neg	r0, r0
    and	r0, r1
    orr	r0, r3
    strb	r0, [r2, #1]
    mov	r0, sp
    movs	r1, #0
    bl	F_08030834
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	sp, #24
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
