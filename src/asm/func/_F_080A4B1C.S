.file "_F_080A4B1C.S"
.thumb
    push	{r4, r5, lr}
    ldr	r0, =0x03000040
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r4, #0
    ldr	r1, =0x000004D4
    add	r5, r0, r1
.L_loop:
    ldmia	r5!, {r0}
    bl	F_080A8164
    add	r4, #1
    cmp	r4, #3
    bls	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
