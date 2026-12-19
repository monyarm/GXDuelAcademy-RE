.file "_F_080F163C.S"
.thumb
F_080F163C:
    push	{lr}
    ldr	r2, =SoundDriver
    movs	r1, #217
    lsl	r1, r1, #2
    add	r0, r2, r1
    ldrh	r1, [r0, #0]
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =SoundDriver_unk_36A
    add	r0, r2, r1
    movs	r1, #0
    ldrsh	r0, [r0, r1]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
    neg	r0, r0
.L_return:
    pop	{r1}
    bx	r1
