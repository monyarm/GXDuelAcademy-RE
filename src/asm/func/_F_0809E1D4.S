.file "_F_0809E1D4.S"
.thumb
F_0809E1D4:
    push	{r4, r5, lr}
    ldr	r1, =REG_BG0CNT
    ldr	r2, =0x00001C08
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00001D09
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00001E0E
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    add	r2, #244
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #192
    lsl	r1, r1, #9
    bl	CallsFastClearMemory
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, =F_0809E018+1
    str	r1, [r0, #0]
    ldr	r0, =UnkRam_030019B0
    bl	F_080A7D64
    bl	F_080A17A8
    movs	r5, #0
    ldr	r4, =L_08017D7000 + 0xA4
.L_loop:
    ldrh	r1, [r4, #4]
    ldr	r2, [r4, #0]
    add	r0, r5, #0
    bl	F_080BD690
    add	r4, #8
    add	r5, #1
    cmp	r5, #2
    bls	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
