.file "_F_08024628.S"
.thumb
    bl	HandleWinCondition
    cmp	r0, #0
    beq	.L_skip
    movs	r3, #241
    lsl	r3, r3, #3
    add	r2, r6, r3
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r5, [r2, #0]
    and	r0, r5
    strb	r0, [r2, #0]
    ldr	r0, =0x00000545
    add	r2, r6, r0
    movs	r0, #0
    strb	r0, [r2, #0]
    ldr	r3, =0x00000544
    add	r2, r6, r3
    add	r0, r1, #0
    ldrb	r5, [r2, #0]
    and	r0, r5
    strb	r0, [r2, #0]
    ldrb	r0, [r4, #0]
    and	r1, r0
    strb	r1, [r4, #0]
    ldr	r1, =0x000007BC
    add	r2, r6, r1
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =0x02019EE0
    ldr	r0, =0xFFFFFE01
    ldrh	r3, [r2, #0]
    and	r0, r3
    .hword 0xE06E   @ b.n	0x802474e
    .ltorg
.L_skip:
    ldr	r0, =0x02020630
    ldr	r2, =0x00000351
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    blt	.L_skip_2
    b	F_08023F06
.L_skip_2:
    movs	r0, #1
    ldrb	r3, [r4, #0]
    and	r0, r3
    movs	r1, #20
    orr	r0, r1
    strb	r0, [r4, #0]
    b	F_08023F06
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
