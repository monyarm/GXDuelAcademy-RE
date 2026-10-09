.file "_F_0801389C.S"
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
    bne	.L_skip
    b	F_08013B40
.L_skip:
    movs	r0, #31
    ldrb	r3, [r7, #2]
    and	r0, r3
    cmp	r0, #15
    beq	.L_skip_2
    b	F_08013B40
.L_skip_2:
    ldr	r0, [r7, #4]
    movs	r4, #200
    lsl	r4, r4, #2
    add	r0, r0, r4
    b	F_08013B3E
