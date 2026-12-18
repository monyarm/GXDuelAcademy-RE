.file "_F_080A5014.S"
.thumb
F_080A5014:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    add	r5, r3, #0
    add	r5, #80
    ldrh	r1, [r5, #0]
    add	r1, #224
    lsl	r1, r1, #1
    ldr	r0, =VRAM + 0x7000
    add	r2, r1, r0
    add	r4, r3, #0
    add	r4, #78
    ldrh	r0, [r4, #0]
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r0, [r2, #0]
    ldr	r2, =VRAM + 0x7040
    add	r1, r1, r2
    add	r0, #224
    strh	r0, [r1, #0]
    add	r1, r3, #0
    add	r1, #76
    ldrh	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip
    ldrh	r0, [r4, #0]
    add	r0, #1
    ldrh	r1, [r1, #0]
    bl	BiosMod
    strh	r0, [r4, #0]
.L_skip:
    ldrh	r0, [r5, #0]
    add	r0, #1
    movs	r1, #32
    bl	BiosMod
    strh	r0, [r5, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
