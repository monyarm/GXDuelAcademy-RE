.file "_F_08092620.S"
.thumb
    push	{r4, r5, lr}
    ldr	r5, =UnkRam_020281F8
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	F_08092210
    ldrb	r4, [r5, #2]
    add	r4, #1
    strb	r4, [r5, #2]
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    add	r1, #1
    movs	r0, #32
    bl	F_080F240C
    cmp	r4, r0
    ble	.L_skip_3
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	F_08092210
    ldrb	r0, [r5, #1]
    cmp	r0, #0
    beq	.L_skip_4
    sub	r0, #1
    strb	r0, [r5, #1]
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_3
.L_skip_4:
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    ldr	r1, =DuelFieldState
    ldr	r0, =0x0000FFDF
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
