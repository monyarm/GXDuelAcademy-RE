.file "_F_080EEC40.S"
.thumb
F_080EEC40:
    push	{r4, lr}
    bl	F_080A80C0
    ldr	r4, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r4, r1
    movs	r1, #0
    str	r1, [r0, #0]
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r1, [r0, #0]
    ldr	r0, =MapScreen
    ldr	r2, =MapScreen_unk_1538
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    bl	F_080E17E0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =F_0809FCA0+1
    bl	F_080E17E0
    movs	r0, #136
    lsl	r0, r0, #2
    add	r1, r4, r0
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #0]
    ldr	r2, =BaseMemoryAddr
    ldr	r0, =0x00004CE8
    add	r1, r2, r0
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =0x0000384C
    add	r1, r2, r0
    ldr	r0, =0x00000FFF
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #20
    bne	.L_skip_3
    ldr	r0, =0x0000613C
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #22
    movs	r1, #1
    bl	F_080E6CAC
    b	.L_skip_2
    .ltorg
.L_skip_3:
    ldr	r1, =0x0000613C
    add	r0, r2, r1
    movs	r1, #7
    ldrh	r2, [r0, #0]
    and	r1, r2
    strh	r1, [r0, #0]
    movs	r1, #2
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    movs	r0, #147
    bl	F_080E6A4C
.L_skip_2:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
