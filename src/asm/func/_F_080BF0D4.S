.file "_F_080BF0D4.S"
.thumb
F_080BF0D4:
    push	{r4, r5, r6, lr}
    ldr	r5, =ScreenWork
    ldrh	r6, [r5, #44]
    add	r6, #16
    add	r0, r6, #0
    movs	r1, #18
    bl	F_080F24A4
    lsl	r4, r0, #1
    add	r4, r4, r0
    lsl	r4, r4, #7
    ldr	r0, =VRAM + 0xB7C0
    add	r4, r4, r0
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #1
    bl	F_080B64E8
    ldrh	r0, [r5, #44]
    add	r0, #1
    strh	r0, [r5, #44]
    bl	F_080BEBA0
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
