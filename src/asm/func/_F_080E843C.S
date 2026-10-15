.file "_F_080E843C.S"
.thumb
    push	{r4, lr}
    add	r1, r0, #0
    ldr	r4, =ScreenWork + 0x30
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_080E487C
    add	r0, r4, #0
    bl	F_080E4784
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
