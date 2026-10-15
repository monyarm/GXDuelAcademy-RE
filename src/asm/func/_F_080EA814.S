.file "_F_080EA814.S"
.thumb
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #0
    cmp	r2, #8
    bls	.L_skip
    movs	r1, #4
    b	.L_skip_2
.L_skip:
    cmp	r2, #6
    bls	.L_skip_2
    movs	r1, #1
.L_skip_2:
    ldr	r4, =UnkRam_0202B024
    add	r0, r4, #0
    movs	r2, #0
    bl	F_080E46C0
    lsl	r1, r5, #16
    orr	r1, r6
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	F_080E487C
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
