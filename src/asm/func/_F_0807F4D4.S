.file "_F_0807F4D4.S"
.thumb
F_0807F4D4:
    movs	r3, #0
    ldr	r0, =UnkRam_02028240
    ldrh	r1, [r0, #2]
    add	r2, r0, #0
    cmp	r1, #48
    beq	.L_skip
    cmp	r1, #48
    bgt	.L_skip_2
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r1, #80
    bne	.L_skip_4
    ldrb	r0, [r2, #6]
    cmp	r0, #1
    beq	.L_skip_4
    b	.L_skip_5
.L_skip:
    ldrb	r1, [r2, #6]
    cmp	r1, #2
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_3:
    ldrb	r0, [r2, #6]
    cmp	r0, #3
    beq	.L_skip_4
.L_skip_5:
    movs	r3, #1
.L_skip_4:
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r2, #10]
    and	r0, r1
    orr	r0, r3
    strb	r0, [r2, #10]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
