.file "_F_080C21EC.S"
.thumb
F_080C21EC:
    push	{r4, lr}
    ldr	r4, =PdaRecordScreen
    ldrh	r1, [r4, #8]
    add	r2, r1, #0
    add	r2, #14
    ldrh	r0, [r4, #6]
    cmp	r2, r0
    bge	.L_return
    ldr	r3, =OBJ_VRAM + 0x4000
    add	r0, r2, #0
    asr	r0, r0, #4
    lsl	r0, r0, #4
    sub	r0, r2, r0
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #7
    add	r3, r1, r3
    add	r0, r3, #0
    add	r1, r2, #0
    movs	r2, #1
    bl	F_080B64E8
    ldrh	r0, [r4, #8]
    add	r0, #1
    strh	r0, [r4, #8]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
