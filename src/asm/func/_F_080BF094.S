.file "_F_080BF094.S"
.thumb
F_080BF094:
    push	{r4, r5, lr}
    ldr	r0, =ScreenWork
    ldrh	r1, [r0, #44]
    sub	r1, #1
    strh	r1, [r0, #44]
    ldrh	r5, [r0, #44]
    add	r0, r5, #0
    movs	r1, #18
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r4, r0, #1
    add	r4, r4, r0
    lsl	r4, r4, #7
    ldr	r0, =VRAM + 0xB7C0
    add	r4, r4, r0
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #1
    bl	F_080B64E8
    bl	F_080BEBA0
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
