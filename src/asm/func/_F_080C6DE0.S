.file "_F_080C6DE0.S"
.thumb
F_080C6DE0:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =UnkRam_02019D70
    ldr	r1, [r0, #8]
    lsr	r1, r1, #12
    add	r1, #48
    lsl	r2, r1, #24
    movs	r1, #224
    lsl	r1, r1, #19
    and	r1, r2
    lsr	r7, r1, #24
    add	r6, r0, #0
    cmp	r7, #0
    bne	.L_skip
    lsr	r0, r2, #27
    add	r3, r0, #0
    add	r3, #25
    cmp	r3, #31
    bls	.L_skip_2
    add	r0, r3, #0
    sub	r0, #32
    lsl	r0, r0, #24
    lsr	r3, r0, #24
.L_skip_2:
    ldrb	r1, [r6, #11]
    lsr	r0, r1, #5
    movs	r1, #31
    ldrb	r2, [r6, #12]
    and	r1, r2
    lsl	r1, r1, #3
    orr	r1, r0
    add	r1, #25
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    ldrh	r0, [r6, #10]
    lsl	r2, r0, #19
    lsr	r0, r2, #24
    add	r0, #5
    cmp	r1, r0
    blt	.L_skip_3
    sub	r0, r1, #5
    lsr	r1, r2, #24
    sub	r0, r0, r1
    lsl	r0, r0, #24
    lsr	r1, r0, #24
.L_skip_3:
    lsl	r3, r3, #1
    ldr	r0, =VRAM + 0xA00
    add	r5, r3, r0
    movs	r0, #144
    lsl	r0, r0, #1
    add	r4, r1, r0
    lsr	r0, r2, #24
    cmp	r1, r0
    bls	.L_skip_4
    strh	r7, [r5, #0]
    ldr	r1, =VRAM + 0xA40
    add	r0, r3, r1
    strh	r7, [r0, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r7, #128
    lsl	r7, r7, #6
    add	r2, r7, #0
    add	r0, r4, #0
    orr	r0, r2
    strh	r0, [r5, #0]
    ldr	r0, =VRAM + 0xA40
    add	r1, r3, r0
    add	r0, r4, #0
    add	r0, #64
    orr	r0, r2
    strh	r0, [r1, #0]
.L_skip_5:
    ldrb	r2, [r6, #11]
    lsr	r0, r2, #5
    movs	r4, #31
    add	r1, r4, #0
    ldrb	r3, [r6, #12]
    and	r1, r3
    lsl	r1, r1, #3
    orr	r1, r0
    add	r1, #1
    movs	r0, #7
    and	r0, r1
    lsl	r0, r0, #5
    add	r3, r4, #0
    and	r3, r2
    orr	r3, r0
    strb	r3, [r6, #11]
    lsr	r0, r1, #3
    and	r0, r4
    movs	r5, #32
    neg	r5, r5
    add	r2, r5, #0
    ldrb	r7, [r6, #12]
    and	r2, r7
    orr	r2, r0
    strb	r2, [r6, #12]
    movs	r0, #255
    and	r1, r0
    ldrh	r7, [r6, #10]
    lsl	r0, r7, #19
    lsr	r0, r0, #24
    add	r0, #5
    cmp	r1, r0
    blt	.L_skip
    and	r3, r4
    strb	r3, [r6, #11]
    and	r2, r5
    strb	r2, [r6, #12]
.L_skip:
    ldr	r3, =REG_BG1HOFS
    ldr	r2, [r6, #8]
    lsr	r1, r2, #12
    add	r1, #1
    lsl	r1, r1, #24
    asr	r1, r1, #8
    lsr	r1, r1, #16
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #8]
    lsl	r0, r0, #12
    asr	r0, r0, #24
    strh	r0, [r3, #0]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
