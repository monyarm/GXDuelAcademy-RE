.file "_F_080135B4.S"
.thumb
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    b	F_08013AEC
F_080135BC:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    movs	r0, #31
    ldrb	r4, [r7, #2]
    and	r0, r4
    cmp	r0, #7
    bne	.L_skip_2
    b	F_08013B40
.L_skip_2:
    mov	r5, sl
    lsl	r0, r5, #2
    add	r0, sl
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    b	F_08013B3E
F_080135F0:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_3
    b	F_08013B40
.L_skip_3:
    ldr	r0, [r7, #4]
    ldr	r1, .L_pool
    b	F_08013AF6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool:
    .word 0xFFFFFE0C
F_08013608:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_4
    b	F_08013B40
.L_skip_4:
    ldr	r0, [r7, #4]
    movs	r3, #175
    lsl	r3, r3, #2
    add	r0, r0, r3
    movs	r1, #200
    mov	r4, sl
    mul	r4, r1
    add	r1, r4, #0
    sub	r0, r0, r1
    b	F_08013B3E
F_08013632:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_5
    b	F_08013B40
.L_skip_5:
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    cmp	r0, #15
    beq	.L_skip_6
    b	F_08013B40
.L_skip_6:
    ldr	r0, [r7, #4]
    movs	r1, #175
    lsl	r1, r1, #2
    add	r0, r0, r1
    b	F_08013B3E
F_08013654:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    cmp	r0, #0
    bne	.L_skip_7
    b	F_08013B40
.L_skip_7:
    ldr	r0, [r7, #4]
    ldr	r4, .L_pool_2
    add	r0, r0, r4
    b	F_08013B3E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_2:
    .word 0xFFFFFE0C
F_08013678:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_8
    b	F_08013B40
.L_skip_8:
    ldr	r0, [r7, #4]
    movs	r6, #250
    lsl	r6, r6, #2
    add	r0, r0, r6
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    ldr	r1, .L_pool_3
    b	F_08013AFC
.L_pool_3:
    .word 0xFFFFFC18
F_08013698:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    cmp	r0, #0
    bne	.L_skip_9
    b	F_08013B40
.L_skip_9:
    movs	r0, #31
    ldrb	r4, [r7, #2]
    and	r0, r4
    cmp	r0, #15
    beq	.L_skip_10
    b	F_08013B40
.L_skip_10:
    ldr	r0, [r7, #4]
    movs	r5, #200
    lsl	r5, r5, #2
    b	F_08013B3C
