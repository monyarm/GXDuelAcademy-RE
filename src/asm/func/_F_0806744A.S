.file "_F_0806744A.S"
.thumb
    mov	r1, sl
    strb	r0, [r1, #11]
    movs	r0, #0
    .hword 0xE03C   @ b.n	0x80674cc
    .hword 0x0000
    strh	r4, [r4, #48]
    lsr	r2, r7, #1
    movs	r2, #80
    lsl	r2, r0, #8
    cmp	r3, #8
    .hword 0x0000
    asr	r2, r2, #29
    .hword 0x0000
    lsl	r7, r1, #31
    .hword 0x0000
    .hword 0x0000
    movs	r2, #96
    strh	r2, [r4, #2]
    .hword 0x0000
    strh	r3, [r7, #0]
    .hword 0x0000
    ldr	r4, .L_pool
    mov	r3, sl
    ldrh	r3, [r3, #2]
    lsl	r2, r3, #19
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_pool_2
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    movs	r2, #1
    sub	r0, r2, r6
    and	r0, r2
    lsl	r0, r0, #7
    and	r0, r3
    cmp	r1, r0
    bne	.L_skip
    mov	r0, sl
    strb	r2, [r0, #11]
    movs	r0, #0
    .hword 0xE009   @ b.n	0x80674cc
.L_pool:
    .word PlayerDuelData
.L_pool_2:
    .word 0x00002B08
.L_skip:
    movs	r1, #0
    movs	r0, #4
    mov	r2, sl
    strb	r0, [r2, #10]
    strb	r1, [r2, #11]
