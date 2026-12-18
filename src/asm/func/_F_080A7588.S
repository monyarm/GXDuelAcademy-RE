.file "_F_080A7588.S"
.thumb
F_080A7588:
    push	{r4, r5, lr}
    movs	r5, #0
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    ldrb	r1, [r2, #16]
    lsr	r0, r1, #4
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    blt	.L_skip_2
    cmp	r0, #3
    bgt	.L_skip_2
    ldr	r0, =0x0000053E
    add	r4, r2, r0
    ldrh	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_3
    cmp	r0, #1
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    bl	F_080A406C
    b	.L_skip_6
.L_skip_4:
    bl	F_080A3F08
    b	.L_skip_7
.L_skip:
    ldr	r1, =0x0000053E
    add	r4, r2, r1
    ldrh	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_skip_8
    bl	F_080A4374
.L_skip_6:
    cmp	r0, #1
    bne	.L_skip_2
.L_skip_7:
    ldrh	r0, [r4, #0]
    add	r0, #1
    strh	r0, [r4, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r1, =0x000004D2
    add	r0, r2, r1
    movs	r1, #20
    strh	r1, [r0, #0]
    movs	r1, #154
    lsl	r1, r1, #3
    add	r0, r2, r1
    strh	r5, [r0, #0]
.L_skip_5:
    movs	r5, #1
.L_skip_2:
    add	r0, r5, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
