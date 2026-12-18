.file "_F_08031174.S"
.thumb
F_08031174:
    push	{r4, r5, lr}
    sub	sp, #24
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r4, sp
    movs	r3, #1
    and	r0, r3
    movs	r3, #2
    neg	r3, r3
    ldrb	r5, [r4, #0]
    and	r3, r5
    orr	r3, r0
    strb	r3, [r4, #0]
    mov	r3, sp
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r4, [r3, #0]
    and	r0, r4
    orr	r0, r1
    strh	r0, [r3, #0]
    movs	r0, #63
    and	r2, r0
    lsl	r2, r2, #13
    ldr	r0, [sp, #0]
    ldr	r1, =0xFFF81FFF
    and	r0, r1
    orr	r0, r2
    str	r0, [sp, #0]
    mov	r0, sp
    movs	r1, #0
    bl	F_08030834
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	sp, #24
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
