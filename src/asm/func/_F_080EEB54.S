.file "_F_080EEB54.S"
.thumb
F_080EEB54:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =SysState
    ldr	r0, =0x000001F3
    add	r7, r5, r0
    ldrb	r2, [r7, #0]
    lsr	r1, r2, #6
    movs	r3, #250
    lsl	r3, r3, #1
    add	r4, r5, r3
    movs	r6, #63
    add	r0, r6, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    lsl	r0, r0, #2
    orr	r0, r1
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
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_4
    ldr	r0, =UnkRam_03002ED0
    ldrh	r1, [r0, #40]
    movs	r3, #136
    lsl	r3, r3, #2
    add	r0, r5, r3
    strh	r1, [r0, #0]
    bl	BgResetOffsets
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	F_080DB820
    b	.L_skip_7
.L_skip_5:
    bl	F_080DBB84
    cmp	r0, #1
    bne	.L_skip_4
.L_skip_7:
    ldrb	r3, [r7, #0]
    lsr	r0, r3, #6
    add	r1, r6, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r6, #0
    and	r0, r3
    orr	r0, r2
    strb	r0, [r7, #0]
    lsr	r1, r1, #2
    and	r1, r6
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_4
.L_skip_6:
    movs	r0, #249
    lsl	r0, r0, #1
    add	r2, r5, r0
    ldr	r1, =0xFFFFC03F
    add	r0, r1, #0
    ldrh	r3, [r2, #0]
    and	r0, r3
    strh	r0, [r2, #0]
    add	r0, r6, #0
    ldrb	r2, [r7, #0]
    and	r0, r2
    strb	r0, [r7, #0]
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    strb	r0, [r4, #0]
    ldrh	r0, [r4, #0]
    and	r1, r0
    strh	r1, [r4, #0]
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFC03FFF
    and	r0, r1
    str	r0, [r4, #0]
.L_skip_4:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
