.file "_F_0800457C.S"
.thumb
F_0800457C:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r7, r1, #0
    add	r4, r2, #0
    add	r6, r3, #0
    ldr	r0, =SysState
    movs	r1, #232
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r5, [r0, #0]
    add	r0, r5, #0
    movs	r1, #40
    bl	CallsFastClearMemory
    movs	r0, #63
    ldrb	r2, [r5, #3]
    and	r0, r2
    strb	r0, [r5, #3]
    ldr	r1, =0x00003FFF
    and	r1, r4
    ldr	r0, =0xFFFFC000
    ldrh	r2, [r5, #2]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #2]
    movs	r0, #0
    strh	r6, [r5, #4]
    strh	r0, [r5, #8]
    movs	r0, #1
    ldr	r1, [sp, #20]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r6, #5
    movs	r2, #160
    lsl	r2, r2, #19
    add	r0, r0, r2
    movs	r1, #0
    bl	F_08004548
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r0, r6, #5
    ldr	r1, =OBJ_PLTT
    add	r0, r0, r1
    movs	r1, #0
    bl	F_08004548
.L_skip_2:
    str	r7, [r5, #24]
    cmp	r7, #0
    beq	.L_skip_3
    add	r0, r7, #0
    bl	F_080E137C
.L_skip_3:
    ldr	r2, [sp, #20]
    str	r2, [r5, #20]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
