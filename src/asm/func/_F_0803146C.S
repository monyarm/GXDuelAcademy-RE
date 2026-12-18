.file "_F_0803146C.S"
.thumb
F_0803146C:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #24
    mov	r4, sp
    ldmia	r0!, {r5, r6, r7}
    stmia	r4!, {r5, r6, r7}
    ldmia	r0!, {r5, r6, r7}
    stmia	r4!, {r5, r6, r7}
    mov	r4, sp
    movs	r0, #255
    and	r3, r0
    lsl	r3, r3, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r5, [r4, #0]
    and	r0, r5
    orr	r0, r3
    strh	r0, [r4, #0]
    mov	r3, sp
    movs	r0, #1
    and	r2, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r6, [r3, #0]
    and	r0, r6
    orr	r0, r2
    strb	r0, [r3, #0]
    mov	r0, sp
    bl	F_08030834
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	sp, #24
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
