.file "_F_08013830.S"
.thumb
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    cmp	r0, #15
    bne	.L_skip
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    add	r0, r0, r1
    str	r0, [r7, #8]
.L_skip:
    movs	r0, #4
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_2
    b	F_08013B40
.L_skip_2:
    movs	r0, #32
    neg	r0, r0
    ldrb	r3, [r7, #2]
    and	r0, r3
    movs	r1, #1
F_08013874:
    orr	r0, r1
    strb	r0, [r7, #2]
    b	F_08013B40
