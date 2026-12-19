.file "_F_080E5BA4.S"
.thumb
F_080E5BA4:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    add	r6, r4, #0
    cmp	r4, #0
    beq	.L_skip
    add	r0, r4, #0
    bl	F_080DD52C
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r6, =BaseMemoryAddr
    lsl	r0, r5, #3
    add	r0, r0, r5
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r1, =0x00004B08
    add	r3, r0, r1
    ldrb	r2, [r3, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #25
    ldr	r1, [r3, #0]
    lsl	r2, r1, #14
    lsr	r1, r2, #25
    add	r0, r0, r1
    cmp	r0, #98
    bgt	.L_skip
    add	r0, r1, #0
    lsl	r0, r0, #1
    movs	r1, #198
    mul	r1, r5
    add	r0, r0, r1
    ldr	r2, =UnkRam_020044B8 - BaseMemoryAddr
    add	r1, r6, r2
    add	r0, r0, r1
    strh	r4, [r0, #0]
    ldr	r2, [r3, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #11
    ldr	r0, =0xFFFC07FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r4, [pc, #72]
    lsl	r0, r5, #3
    add	r0, r0, r5
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r1, =0x00004B08
    add	r3, r0, r1
    ldrb	r0, [r3, #0]
    lsl	r2, r0, #25
    lsr	r1, r2, #25
    ldr	r0, [r3, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #25
    add	r1, r1, r0
    cmp	r1, #98
    bgt	.L_skip
    lsr	r0, r2, #24
    movs	r1, #198
    mul	r1, r5
    add	r0, r0, r1
    ldr	r2, =0x00003858
    add	r1, r4, r2
    add	r0, r0, r1
    strh	r6, [r0, #0]
    ldrb	r2, [r3, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000
    .hword 0x0000
    lsl	r0, r0, #8
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
