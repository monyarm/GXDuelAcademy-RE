.file "_F_080F0F04.S"
.thumb
F_080F0F04:
    push	{r4, r5, lr}
    ldr	r2, =SoundDriver
    movs	r1, #217
    lsl	r1, r1, #2
    add	r4, r2, r1
    ldrh	r3, [r4, #0]
    movs	r5, #128
    lsl	r5, r5, #1
    add	r1, r5, #0
    movs	r5, #0
    orr	r1, r3
    strh	r1, [r4, #0]
    ldr	r3, =SoundDriver_unk_381
    add	r1, r2, r3
    strb	r5, [r1, #0]
    movs	r5, #224
    lsl	r5, r5, #2
    add	r2, r2, r5
    strb	r0, [r2, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
