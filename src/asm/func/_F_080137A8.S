.file "_F_080137A8.S"
.thumb
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r6, r5, #1
    mov	r9, r6
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    ldrh	r3, [r7, #0]
    lsl	r0, r3, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x0000129E
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_3
    ldr	r0, =0x00000FC9
    cmp	r1, r0
    beq	.L_skip_2
    b	F_08013B40
    .ltorg
.L_skip_3:
    ldr	r0, =0x0000142D
    cmp	r1, r0
    beq	.L_skip_2
    b	F_08013B40
.L_skip_2:
    ldr	r0, [r7, #4]
    movs	r4, #175
    lsl	r4, r4, #2
    add	r0, r0, r4
    str	r0, [r7, #4]
F_080137F2:
    add	r5, #1
    mov	r9, r5
    ldr	r5, [sp, #52]
    add	r5, #1
    mov	r8, r5
    b	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
