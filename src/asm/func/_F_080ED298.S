.file "_F_080ED298.S"
.thumb
F_080ED298:
    push	{r4, r5, r6, lr}
    ldr	r5, =UnkRam_03002F10
    ldr	r0, [r5, #0]
    bl	F_080A8164
    movs	r4, #0
    ldrh	r0, [r5, #34]
    cmp	r4, r0
    bcs	.L_skip
    add	r6, r5, #4
.L_loop:
    ldmia	r6!, {r0}
    bl	F_080A8164
    add	r4, #1
    ldrh	r2, [r5, #34]
    cmp	r4, r2
    bcc	.L_loop
.L_skip:
    ldr	r1, =REG_WINOUT
    ldr	r2, =0x00003F1F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r1, =UnkRam_03002F10
    movs	r0, #30
    strh	r0, [r1, #32]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
