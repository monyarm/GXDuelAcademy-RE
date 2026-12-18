.file "_F_080F1368.S"
.thumb
F_080F1368:
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldr	r3, =UnkRam_03000D6C
    cmp	r4, #0
    bge	.L_skip
    movs	r2, #8
    movs	r4, #128
.L_loop:
    ldrb	r1, [r3, #31]
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    add	r3, #40
    sub	r2, #1
    cmp	r2, #0
    bne	.L_loop
    ldr	r0, =SoundDriver
    movs	r1, #218
    lsl	r1, r1, #2
    add	r0, r0, r1
    movs	r1, #0
    ldrsh	r0, [r0, r1]
    cmp	r0, #0
    bge	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r2, #8
    movs	r5, #128
.L_loop_2:
    ldrb	r1, [r3, #31]
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    movs	r1, #14
    ldrsh	r0, [r3, r1]
    cmp	r0, r4
    beq	.L_skip_2
.L_skip_5:
    add	r3, #40
    sub	r2, #1
    cmp	r2, #0
    bne	.L_loop_2
    ldr	r0, =SoundDriver
    movs	r1, #218
    lsl	r1, r1, #2
    add	r0, r0, r1
    movs	r1, #0
    ldrsh	r0, [r0, r1]
    cmp	r0, r4
    beq	.L_skip_3
.L_skip_4:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
    b	.L_return
.L_skip_3:
    movs	r0, #2
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
