.file "_F_08015A58.S"
.thumb
F_08015A58:
    push	{r4, r5, lr}
    sub	sp, #24
    add	r1, r2, #0
    mov	r4, sp
    movs	r2, #1
    and	r0, r2
    movs	r2, #2
    neg	r2, r2
    ldrb	r5, [r4, #0]
    and	r2, r5
    orr	r2, r0
    strb	r2, [r4, #0]
    lsl	r1, r1, #24
    lsl	r3, r3, #24
    lsr	r1, r1, #8
    orr	r1, r3
    lsr	r1, r1, #16
    mov	r0, sp
    bl	CanTargetEquip
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	sp, #24
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    movs	r0, #0
    bx	lr
