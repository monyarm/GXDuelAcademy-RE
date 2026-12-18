.file "_F_080C8014.S"
.thumb
F_080C8014:
    push	{r4, lr}
    ldr	r4, =UnkRam_02019D70
    ldrb	r0, [r4, #1]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    bl	F_080C6EF8
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #192
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldrh	r0, [r4, #2]
    cmp	r0, #0
    beq	.L_skip_8
    ldrb	r2, [r4, #8]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    bic	r1, r0
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #8]
    movs	r0, #0
    bl	F_080E6D88
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_skip_9
.L_skip_7:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    movs	r0, #3
    strb	r0, [r4, #0]
    movs	r0, #2
    bl	F_080E6D88
    b	.L_skip_4
.L_skip_10:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldrb	r1, [r4, #8]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_11
    cmp	r0, #1
    beq	.L_skip_12
    b	.L_skip_9
.L_skip_11:
    movs	r0, #1
    bl	F_080E6D88
    ldrb	r0, [r4, #1]
    add	r0, #1
    b	.L_skip_13
.L_skip_12:
    ldrh	r0, [r4, #2]
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #1
    bl	F_080E6D88
    b	.L_skip_4
.L_skip:
    bl	F_080C6EF8
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #0
    beq	.L_skip_9
    ldrb	r0, [r4, #1]
    add	r0, #1
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #0
    bl	F_080B0314
    cmp	r0, #0
    beq	.L_skip_9
    ldrb	r0, [r4, #1]
    add	r0, #1
    b	.L_skip_13
.L_skip_6:
    bl	F_080B07A4
    cmp	r0, #0
    beq	.L_skip_9
    bl	F_080ABAB0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    bl	F_080ABAB0
    strh	r0, [r4, #2]
.L_skip_14:
    movs	r0, #0
    strb	r0, [r4, #0]
.L_skip_13:
    strb	r0, [r4, #1]
.L_skip_9:
    movs	r0, #0
    b	.L_return
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
