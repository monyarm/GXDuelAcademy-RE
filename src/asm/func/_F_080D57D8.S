.file "_F_080D57D8.S"
.thumb
F_080D57D8:
    push	{lr}
    bl	F_080D638C
    bl	F_080D6E3C
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003F48
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x00000808
    add	r0, r3, #0
    strh	r0, [r1, #0]
    ldr	r1, =ScreenWork
    movs	r0, #128
    ldrb	r2, [r1, #16]
    orr	r0, r2
    strb	r0, [r1, #16]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    sub	r3, #8
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
