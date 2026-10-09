.file "_F_080929EC.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #52
    str	r0, [sp, #0]
    ldr	r0, =0x03000040
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    str	r0, [sp, #4]
    ldr	r4, =0x02028160
    add	r0, r4, #0
    add	r0, #40
    ldrb	r0, [r0, #0]
    str	r0, [sp, #8]
    add	r5, r4, #0
    add	r5, #41
    ldrb	r2, [r5, #0]
    str	r2, [sp, #12]
    add	r0, r4, #0
    add	r0, #42
    ldrb	r0, [r0, #0]
    str	r0, [sp, #16]
    add	r0, r4, #0
    add	r0, #43
    ldrb	r0, [r0, #0]
    str	r0, [sp, #20]
    add	r0, r4, #0
    add	r0, #44
    ldrb	r0, [r0, #0]
    str	r0, [sp, #24]
    bl	F_08008CF4
    bl	F_08008C6C
    add	r1, r0, #0
    movs	r3, #0
    str	r3, [sp, #32]
    movs	r7, #128
    lsl	r7, r7, #2
    add	r0, r7, #0
    movs	r7, #0
    ldrh	r2, [r4, #4]
    orr	r0, r2
    strh	r0, [r4, #4]
    movs	r0, #1
    neg	r0, r0
    cmp	r1, #255
    beq	.L_skip
    add	r0, r1, #0
.L_skip:
    ldr	r1, [sp, #0]
    bl	F_08079B6C
    cmp	r0, #0
    .hword 0xD149   @ bne.n	0x8092af4
    ldr	r0, [sp, #0]
    bl	F_0809269C
    bl	F_0809364E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    movs	r3, #1
    str	r3, [sp, #32]
    ldr	r6, =0x02028160
    .hword 0xE131   @ b.n	0x8092ce0
    .ltorg
    movs	r4, #1
    str	r4, [sp, #32]
    ldr	r6, =0x02028160
    .hword 0xE12B   @ b.n	0x8092ce0
    .ltorg
    movs	r5, #1
    str	r5, [sp, #32]
    .hword 0xE126   @ b.n	0x8092ce0
    movs	r7, #1
    str	r7, [sp, #32]
    .hword 0xE123   @ b.n	0x8092ce0
    movs	r0, #1
    str	r0, [sp, #32]
    ldr	r6, =0x02028160
    .hword 0xE217   @ b.n	0x8092ed0
    .ltorg
    movs	r1, #1
    str	r1, [sp, #32]
    ldr	r6, =0x02028160
    .hword 0xE211   @ b.n	0x8092ed0
    .ltorg
    movs	r2, #1
    str	r2, [sp, #32]
    .hword 0xE20C   @ b.n	0x8092ed0
    movs	r3, #1
    str	r3, [sp, #32]
    .hword 0xE209   @ b.n	0x8092ed0
    movs	r4, #1
    str	r4, [sp, #32]
    ldr	r6, =0x02028160
    .hword 0xE3A3   @ b.n	0x809320c
    .ltorg
    movs	r5, #1
    str	r5, [sp, #32]
    ldr	r6, =0x02028160
    .hword 0xE39D   @ b.n	0x809320c
    .ltorg
