.file "_F_080F0DF4.S"
.thumb
F_080F0DF4:
    push	{lr}
    add	r2, r0, #0
    ldr	r3, =SoundDriver
    movs	r1, #217
    lsl	r1, r1, #2
    add	r0, r3, r1
    ldrh	r1, [r0, #0]
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =SoundDriver_unk_36A
    add	r0, r3, r1
    movs	r1, #0
    ldrsh	r0, [r0, r1]
    cmp	r0, r2
    beq	.L_return
.L_skip:
    add	r0, r2, #0
    bl	F_080F0DA0
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
