.file "validateTargetListStrictCond.S"
.thumb
ValidateTargetListStrictCond:
    push	{r4, r5, lr}
    sub	sp, #4
    add	r4, r0, #0
    add	r5, r1, #0
    add	r3, r2, #0
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    movs	r0, #1
    str	r0, [sp, #0]
    movs	r0, #0
    add	r1, r4, #0
    add	r2, r5, #0
    bl	ValidateTargetList
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	sp, #4
    pop	{r4, r5}
    pop	{r1}
    bx	r1
