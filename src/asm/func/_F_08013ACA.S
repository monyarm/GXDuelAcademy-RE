.file "_F_08013ACA.S"
.thumb
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    .hword 0xD035   @ beq.n	0x8013b40
    ldr	r0, [r7, #4]
    movs	r1, #225
    lsl	r1, r1, #2
    b	F_08013AF6
