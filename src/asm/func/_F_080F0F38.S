.file "_F_080F0F38.S"
.thumb
    push	{r4, lr}
    ldr	r2, =SoundDriver
    movs	r1, #217
    lsl	r1, r1, #2
    add	r4, r2, r1
    ldrh	r3, [r4, #0]
    ldr	r1, =0x0000FEFF
    and	r1, r3
    strh	r1, [r4, #0]
    ldr	r1, =0x00000381
    add	r3, r2, r1
    movs	r1, #16
    strb	r1, [r3, #0]
    movs	r1, #224
    lsl	r1, r1, #2
    add	r2, r2, r1
    strb	r0, [r2, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
