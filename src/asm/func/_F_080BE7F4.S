.file "_F_080BE7F4.S"
.thumb
    push	{r4, lr}
    ldr	r0, =0x000800A0
    movs	r4, #129
    lsl	r4, r4, #7
    movs	r2, #202
    lsl	r2, r2, #3
    add	r1, r4, #0
    bl	F_080E2DF4
    ldr	r0, =0x000800C0
    ldr	r2, =0x00000654
    add	r1, r4, #0
    bl	F_080E2DF4
    ldr	r0, =0x0018001C
    movs	r2, #200
    lsl	r2, r2, #3
    add	r1, r4, #0
    bl	F_080E2DF4
    ldr	r0, =0x0018003C
    ldr	r2, =0x00000644
    add	r1, r4, #0
    bl	F_080E2DF4
    bl	F_080BE6CC
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
