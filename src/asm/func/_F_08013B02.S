.file "_F_08013B02.S"
.thumb
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    .hword 0xD014   @ beq.n	0x8013b40
    ldr	r0, [r7, #4]
    ldr	r2, =0x00000BB8
    add	r0, r0, r2
    b	F_08013B3E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
