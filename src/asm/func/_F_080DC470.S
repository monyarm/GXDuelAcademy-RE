.file "_F_080DC470.S"
.thumb
    push	{lr}
    ldr	r3, =0x04000208
    movs	r0, #0
    strh	r0, [r3, #0]
    ldr	r2, =0x04000200
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFDF
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    strh	r0, [r3, #0]
    ldr	r1, =0x03000000
    movs	r0, #0
    str	r0, [r1, #24]
    bl	F_080DDD10
    pop	{r0}
    bx	r0
    .ltorg
