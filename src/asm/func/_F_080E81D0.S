.file "_F_080E81D0.S"
.thumb
F_080E81D0:
    push	{r4, r5, r6, lr}
    ldr	r1, =SysState
    movs	r0, #250
    lsl	r0, r0, #1
    add	r6, r1, r0
    ldrh	r2, [r6, #0]
    lsl	r0, r2, #18
    lsr	r4, r0, #24
    add	r5, r1, #0
    cmp	r4, #1
    beq	.L_skip
    cmp	r4, #1
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    .hword 0xE085   @ b.n	0x80e82fc
    .ltorg
.L_skip_2:
    cmp	r4, #2
    beq	.L_skip_5
    .hword 0xE080   @ b.n	0x80e82fc
.L_skip_3:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r4, [r0, #0]
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_skip_7
    .ltorg
.L_skip:
    ldr	r6, [pc, #24]
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #29
    lsr	r0, r1, #29
    cmp	r0, #2
    beq	.L_skip_8
    cmp	r0, #3
    beq	.L_skip_9
    lsr	r1, r1, #28
    add	r2, r6, #6
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    b	.L_skip_10
    .hword 0x0000
    add	r2, pc, #0
    lsl	r0, r0, #8
.L_skip_8:
    lsr	r0, r1, #29
    lsr	r1, r1, #28
    add	r2, r6, #6
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    bl	F_08006DD8
    movs	r3, #130
    lsl	r3, r3, #2
    add	r2, r5, r3
    movs	r1, #63
    ldrh	r6, [r6, #2]
    and	r1, r6
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFFC0F
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_11
    .ltorg
.L_skip_9:
    lsr	r4, r1, #29
    lsr	r0, r1, #28
    add	r1, r6, #6
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	F_08079FB0
    add	r1, r0, #0
    add	r0, r4, #0
.L_skip_10:
    bl	F_08006DD8
.L_skip_11:
    ldr	r2, =SysState
    movs	r0, #250
    lsl	r0, r0, #1
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r3
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r1, #129
    lsl	r1, r1, #2
    add	r0, r5, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_13
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r2
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, [pc, #8]
    and	r0, r2
    movs	r1, #192
.L_skip_14:
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_skip_7
    stmia	r0!, {r0, r1, r2, r3, r4, r5}
    .hword 0xFFFF, 0x4A0B   @ vtbl.8	d20, {d15-d17}, d11
    add	r1, r5, r2
    movs	r0, #63
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #250
    lsl	r0, r0, #1
    add	r2, r5, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =0xFFFFC03F
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r1, #64
.L_skip_12:
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_7:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    lsl	r3, r6, #7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
