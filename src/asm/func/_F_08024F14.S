.file "_F_08024F14.S"
.thumb
    movs	r0, #32
    bl	F_080220D4
    ldr	r5, =0x00000544
    add	r3, r6, r5
    ldrb	r2, [r3, #0]
    lsr	r1, r2, #1
    sub	r1, #1
    lsl	r1, r1, #1
    movs	r5, #1
    add	r0, r5, #0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r1, #254
    and	r0, r1
    cmp	r0, #0
    .hword 0xD009   @ beq.n	0x8024f4c
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #2
F_08024F40:
    orr	r0, r1
    strb	r0, [r4, #0]
    bl	F_08023F06
    .ltorg
