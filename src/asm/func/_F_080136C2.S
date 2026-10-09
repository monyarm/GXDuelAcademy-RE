.file "_F_080136C2.S"
.thumb
    movs	r0, #8
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    lsl	r1, r6, #5
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    .hword 0xE0CD   @ b.n	0x8013874
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    cmp	r0, #0
    bne	.L_skip_2
    b	F_08013B40
.L_skip_2:
    movs	r4, #0
    ldr	r5, [r7, #4]
    ldr	r6, [r7, #8]
    mov	sl, r6
    movs	r0, #11
    ldr	r2, [sp, #60]
    add	r1, r2, #0
    mul	r1, r0
    ldr	r3, =PlayerDuelData
    ldr	r6, =0x00005610
    add	r0, r3, r6
    add	r3, r1, r0
    movs	r6, #4
.L_loop:
    ldrb	r2, [r3, #0]
    add	r0, r2, #0
    cmp	r0, #255
    beq	.L_skip_3
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_3
    add	r4, #1
.L_skip_3:
    add	r3, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    lsl	r0, r4, #1
    add	r0, r0, r4
    lsl	r0, r0, #3
    add	r0, r0, r4
    lsl	r0, r0, #5
    .hword 0xE024   @ b.n	0x8013796
    .ltorg
