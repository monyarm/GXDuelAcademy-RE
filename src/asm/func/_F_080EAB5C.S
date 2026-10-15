.file "_F_080EAB5C.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    ldr	r5, =UnkRam_0202B038
    add	r0, r5, #0
    movs	r1, #0
    movs	r2, #0
    bl	F_080E46C0
    lsl	r1, r4, #1
    add	r1, r1, r4
    add	r1, #3
    lsl	r1, r1, #19
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #2
    bl	F_080E487C
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
