.file "_F_080C47B8.S"
.thumb
F_080C47B8:
    push	{r4, lr}
    ldr	r2, =REG_WININ
    ldrh	r3, [r2, #0]
    ldr	r1, =REG_WIN1H
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r4, =0x00008090
    add	r0, r4, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #63
    strh	r0, [r1, #0]
    movs	r0, #15
    and	r0, r3
    movs	r3, #128
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    sub	r2, #72
    ldrh	r0, [r2, #0]
    movs	r4, #128
    lsl	r4, r4, #7
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
