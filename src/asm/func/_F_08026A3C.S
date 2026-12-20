.file "_F_08026A3C.S"
.thumb
F_08026A3C:
    push	{r4, r5, lr}
    add	r5, r0, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsl	r3, r3, #16
    neg	r0, r2
    orr	r0, r2
    lsr	r4, r0, #31
    cmp	r3, #0
    beq	.L_skip
    movs	r0, #2
    orr	r4, r0
.L_skip:
    lsl	r2, r1, #24
    lsr	r2, r2, #24
    movs	r1, #255
    lsl	r1, r1, #8
    add	r0, r1, #0
    orr	r2, r0
    add	r0, r5, #0
    movs	r1, #1
    add	r3, r4, #0
    bl	SetTargetSelectRequest
    pop	{r4, r5}
    pop	{r0}
    bx	r0
