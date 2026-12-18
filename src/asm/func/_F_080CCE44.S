.file "_F_080CCE44.S"
.thumb
F_080CCE44:
    push	{lr}
    ldr	r0, =UnkRam_03001800
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    bl	F_080E17E0
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x0000384C
    add	r1, r1, r0
    ldr	r0, =0x00000FFF
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, =F_080EED00+1
    bl	F_080E17E0
    b	.L_skip_2
    .ltorg
.L_skip_3:
    movs	r0, #2
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_4
    ldr	r0, =F_0809FD74+1
    bl	F_080E17E0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =F_0809FCA0+1
    bl	F_080E17E0
.L_skip_2:
    movs	r0, #0
    pop	{r1}
    bx	r1
    .ltorg
