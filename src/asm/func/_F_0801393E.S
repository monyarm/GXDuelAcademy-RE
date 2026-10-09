.file "_F_0801393E.S"
.thumb
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    ldr	r0, [r7, #4]
    ldr	r1, =0xFFFFFC18
    add	r0, r0, r1
    b	F_08013B3E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
