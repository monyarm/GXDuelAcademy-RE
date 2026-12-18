.file "_F_080DF084.S"
.thumb
F_080DF084:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r3, =TextState
    mov	r8, r3
    ldr	r6, [r3, #0]
    movs	r5, #7
    add	r4, r0, #0
    and	r4, r5
    add	r3, r1, #0
    and	r3, r5
    lsl	r3, r3, #3
    add	r4, r4, r3
    asr	r0, r0, #3
    mov	r5, r8
    ldrh	r5, [r5, #8]
    lsl	r3, r5, #22
    lsr	r3, r3, #24
    asr	r1, r1, #3
    mul	r1, r3
    add	r0, r0, r1
    lsl	r0, r0, #6
    add	r4, r4, r0
    add	r6, r6, r4
    strb	r2, [r6, #0]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
