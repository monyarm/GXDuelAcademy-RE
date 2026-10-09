.file "_F_0801387A.S"
.thumb
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    movs	r0, #31
    ldrb	r5, [r7, #2]
    and	r0, r5
    cmp	r0, #17
    beq	.L_skip_2
    b	F_08013B40
.L_skip_2:
    ldr	r0, [r7, #4]
    movs	r6, #250
    lsl	r6, r6, #1
    add	r0, r0, r6
    b	F_08013B3E
