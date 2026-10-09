.file "_F_080992FC.S"
.thumb
    push	{r4, r5, lr}
    ldr	r0, =0x00200028
    movs	r4, #140
    lsl	r4, r4, #4
    movs	r5, #128
    lsl	r5, r5, #2
    add	r1, r4, #0
    add	r2, r5, #0
    bl	F_080E2DF4
    ldr	r0, =0x00200068
    ldr	r1, =0x000088C0
    movs	r2, #129
    lsl	r2, r2, #2
    bl	F_080E2DF4
    ldr	r0, =0x00200088
    movs	r3, #128
    lsl	r3, r3, #5
    add	r1, r4, #0
    add	r2, r5, #0
    bl	F_080E347C
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
