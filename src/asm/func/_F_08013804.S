.file "_F_08013804.S"
.thumb
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldr	r1, =0x00001414
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_2
    b	F_08013B40
.L_skip_2:
    ldr	r0, [r7, #4]
    movs	r3, #150
    lsl	r3, r3, #1
    add	r0, r0, r3
    b	F_08013B3E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
