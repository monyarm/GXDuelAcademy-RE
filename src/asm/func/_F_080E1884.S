.file "_F_080E1884.S"
.thumb
F_080E1884:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =SysState
    movs	r0, #162
    lsl	r0, r0, #1
    add	r4, r5, r0
    ldrh	r1, [r4, #0]
    movs	r0, #1
    ldrh	r2, [r4, #0]
    movs	r6, #0
    orr	r0, r1
    strh	r0, [r4, #0]
    movs	r7, #254
    lsl	r7, r7, #1
    add	r1, r5, r7
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    ldr	r0, =0x000001FF
    add	r1, r5, r0
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #255
    lsl	r1, r1, #1
    add	r3, r5, r1
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #17
    lsr	r1, r1, #17
    add	r1, #1
    ldr	r7, =0x00007FFF
    add	r0, r7, #0
    and	r1, r0
    ldr	r0, =0xFFFF8000
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
.L_skip:
    ldrh	r1, [r4, #0]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldrh	r0, [r4, #0]
    movs	r1, #2
    orr	r0, r1
    ldrh	r1, [r4, #0]
    orr	r0, r6
    strh	r0, [r4, #0]
    bl	F_080F0884
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r5, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    bl	CallFunctionBxR0
.L_skip_2:
    movs	r7, #244
    lsl	r7, r7, #1
    add	r0, r5, r7
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_3
    bl	CallFunctionBxR0
.L_skip_3:
    ldrh	r0, [r4, #0]
    ldr	r1, =0x0000FFFD
    and	r1, r0
    ldrh	r0, [r4, #0]
    strh	r1, [r4, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary
