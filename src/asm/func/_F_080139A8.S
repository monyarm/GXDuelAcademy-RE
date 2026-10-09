.file "_F_080139A8.S"
.thumb
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r4, r5, #1
    mov	r9, r4
    ldr	r6, [sp, #52]
    add	r6, #1
    mov	r8, r6
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000016B9
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_3
    ldr	r0, =0x0000117B
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =0x000017DF
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #139
.L_skip_4:
    cmp	r1, r0
    beq	.L_skip_3
    b	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =0x000018BE
    cmp	r1, r0
    beq	.L_skip_3
    b	F_08013B40
.L_skip_3:
    ldr	r0, [r7, #4]
    movs	r3, #175
    lsl	r3, r3, #2
    add	r0, r0, r3
    str	r0, [r7, #4]
F_08013A0A:
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    b	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
