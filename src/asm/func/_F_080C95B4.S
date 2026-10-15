.file "_F_080C95B4.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    add	r1, r2, #0
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r6, =UnkRam_0202B010
    add	r0, r6, #0
    movs	r2, #0
    bl	F_080E46C0
    lsl	r4, r4, #16
    orr	r5, r4
    add	r0, r6, #0
    add	r1, r5, #0
    movs	r2, #0
    movs	r3, #2
    bl	F_080E487C
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
