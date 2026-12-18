.file "_F_080034C4.S"
.thumb
F_080034C4:
    push	{r4, lr}
    ldr	r3, =UnkRam_0200A240
    ldr	r0, [r3, #20]
    cmp	r0, #223
    ble	.L_return
    ldr	r2, [r3, #24]
    add	r1, r2, #1
    str	r1, [r3, #24]
    add	r0, r1, #0
    cmp	r1, #0
    bge	.L_skip
    movs	r4, #128
    lsl	r4, r4, #2
    add	r0, r2, r4
.L_skip:
    asr	r0, r0, #9
    lsl	r0, r0, #9
    sub	r0, r1, r0
    str	r0, [r3, #24]
    ldr	r1, =REG_BG1HOFS
    strh	r0, [r1, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
