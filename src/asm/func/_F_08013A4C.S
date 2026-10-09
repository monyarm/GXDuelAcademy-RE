.file "_F_08013A4C.S"
.thumb
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    .hword 0xD06F   @ beq.n	0x8013b40
    ldrh	r0, [r7, #0]
    bl	F_080DD55C
    cmp	r0, #0
    .hword 0xD06A   @ beq.n	0x8013b40
    ldrb	r3, [r7, #3]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    cmp	r0, #6
    .hword 0xD865   @ bhi.n	0x8013b40
    ldr	r0, [r7, #4]
    ldr	r1, =0x000005DC
    b	F_08013AF6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
