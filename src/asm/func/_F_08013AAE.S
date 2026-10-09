.file "_F_08013AAE.S"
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
    .hword 0xD03E   @ beq.n	0x8013b40
    ldr	r0, [r7, #4]
    movs	r1, #200
    lsl	r1, r1, #1
    b	F_08013AF6
