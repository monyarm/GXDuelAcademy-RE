.file "_F_08082228.S"
.thumb
F_08082228:
    ldr	r3, =UnkRam_0202822C
    ldrb	r2, [r3, #0]
    cmp	r2, #0
    beq	.L_skip
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #1
    lsl	r0, r1
    sub	r0, r2, r0
    strb	r0, [r3, #0]
    ldr	r2, =DuelState
    movs	r0, #133
    lsl	r0, r0, #3
    add	r2, r2, r0
    movs	r1, #127
    ldrb	r3, [r3, #0]
    and	r1, r3
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, [pc, #12]
    ldr	r0, =0x0000FFBF
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
    movs	r0, #1
.L_return:
    bx	lr
    .hword 0x0000
    strh	r0, [r4, #10]
    lsl	r2, r0, #8
    .ltorg
