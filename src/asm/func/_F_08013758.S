.file "_F_08013758.S"
.thumb
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    movs	r2, #0
    ldr	r5, [r7, #4]
    ldr	r3, [r7, #8]
    mov	sl, r3
    movs	r0, #11
    ldr	r4, [sp, #60]
    mul	r0, r4
    ldr	r6, =PlayerDuelData
    add	r0, r6, r0
    ldr	r3, =0x00005615
    add	r1, r0, r3
    movs	r6, #5
.L_loop:
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_2
    add	r2, #1
.L_skip_2:
    add	r1, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    lsl	r0, r2, #5
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r2
    lsl	r0, r0, #2
F_08013796:
    add	r1, r5, r0
    str	r1, [r7, #4]
    add	r0, sl
    str	r0, [r7, #8]
    b	F_08013B40
    .ltorg
