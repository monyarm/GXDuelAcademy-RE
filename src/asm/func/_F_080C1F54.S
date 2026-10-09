.file "_F_080C1F54.S"
.thumb
    push	{r4, lr}
    ldr	r0, =0x03000040
    movs	r1, #230
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    ldr	r1, =0x00680040
    movs	r0, #0
    bl	F_08002024
    add	r4, #180
    movs	r0, #3
    strh	r0, [r4, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
